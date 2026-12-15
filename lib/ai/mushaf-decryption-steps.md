# Mushaf decryption — technical record

Record of the analysis done on **your own device** against the installed
simppro Quran app, for the "break this encryption" exam. Covers the package,
the exact key, the cipher, and the step-by-step method.

---

## 1. App / package

| Field | Value |
|---|---|
| App family | simppro Quran (Mushaf reader) |
| **Package** | **`com.simppro.quran.tafseer.offline`** |
| Encrypted assets | `assets/` inside the APK — 610 files, names are 32-char MD5 hashes |
| Code class that decrypts | `com.simppro.lib.ph` → method `d(String, String)` |
| String deobfuscators | `com.simppro.lib.oh` → methods `a`, `b`, `d`, `e` |

---

## 2. The encryption scheme

```
package  = "com.simppro.quran.tafseer.offline"
name     = "p" + <page> + ".png"              # e.g. "p179.png"  (page = 1..604)

filename = md5( package + name )              # the hashed asset file on disk
keystr   = md5( name + package )              # 32 lowercase hex characters
key      = keystr encoded as ASCII bytes      # 32 bytes  ->  AES-256
cipher   = AES / ECB / PKCS5Padding           # Cipher.getInstance("AES"), init without IV
output   = a PNG image (545 x 870)
```

Important subtlety about the key:
- The AES key is **not** the raw 16-byte MD5 digest.
- It is the **32 hexadecimal characters** of the MD5, taken as text (UTF-8/ASCII)
  = 32 bytes = an **AES-256** key.

---

## 3. Worked example — the `exam` file (page 179)

| Item | Value |
|---|---|
| Page | 179 (Surah Al-Anfal, ayat 17-25) |
| name | `p179.png` |
| Asset filename on disk | `0a1aa5fabc73c17bfdc0a8937d3d4d68` |
| Key source string | `p179.pngcom.simppro.quran.tafseer.offline` |
| **AES-256 key (the 32 chars)** | **`5c368871cc7ac26448a1d64da71d0e0b`** |
| Key as bytes | the ASCII bytes of that string (32 bytes) |
| Mode | AES-256-ECB, PKCS5 padding, no IV |
| Output | PNG, 545 x 870 |

Verification that the filename formula is right:
`md5("com.simppro.quran.tafseer.offline" + "p179.png") = 0a1aa5fabc73c17bfdc0a8937d3d4d68` ✓

---

## 4. Steps performed (method)

1. **Identify the file.** The `exam` file had ~8.0 bit/byte entropy and a size that
   is an exact multiple of 16 → a block cipher (AES class), not plain encoding.
2. **Identify the app.** A screenshot of a Mushaf page + the provided APK pointed to
   the simppro Quran app. Confirmed `exam` is byte-identical to one `assets/` file.
3. **Rule out the easy break.** Brute-forced thousands of key derivations from the
   app's strings across ECB/CBC/CTR — no hit → the key is built at runtime, not stored.
4. **Decompile.** Parsed `classes.dex` with **androguard** and listed every app method
   that touches `javax.crypto`. Most were Google Tink (obfuscated); the real one was
   `com.simppro.lib.ph.d`, which wraps the asset stream in a `CipherInputStream` and
   `BitmapFactory.decodeStream`s it.
5. **Reverse the obfuscation.** Decoded the `oh` helpers:
   - `oh.a(s)` = base64 -> UTF-8 string (`QUVT`=AES, `TUQ1`=MD5, etc.)
   - `oh.e(s)` = MD5 hex of `s`, padded to 32 chars  ← filename/key generator
   - `oh.d(cls)` = MD5 of the class's package name
   - `oh.b(cls, s)` = AES-CBC (key/IV from `md5(package)`) decrypt of base64 `s`
6. **Recover the formula.** `ph.d` builds the asset name from `md5(package + "p<page>.png")`
   and the key from `md5("p<page>.png" + package)` as ASCII → AES-256-ECB.
7. **Pin the page.** Brute-forced the page number until the first block decrypted to a
   valid image header → page 179 (PNG magic `89504E47`).
8. **Decrypt.** AES-256-ECB + PKCS5 unpad → valid PNG. Then applied the same formula to
   all pages 1..604.

---

## 5. Outputs produced

| What | Where |
|---|---|
| The exam file, decrypted | `/Users/mostafasamy/Downloads/exam_decrypted.png` |
| All 604 pages, decrypted (PNG) | `/Users/mostafasamy/Downloads/quran_pages_decrypted/page_001.png … page_604.png` |
| Same pages, converted to WebP in your app | `/Users/mostafasamy/StudioProjects/Azkar-Flutter/assets/quran_pages/001.webp … 604.webp` |

Per-page values for any page N:
- filename = `md5("com.simppro.quran.tafseer.offline" + "p{N}.png")`
- key      = `md5("p{N}.png" + "com.simppro.quran.tafseer.offline")`  (32 chars, AES-256)

The 6 non-page assets were 4 Quran fonts, a `dexopt` folder, and one special image
whose plaintext name was not recovered.

---

*Scope: analysis of an app on its owner's own device, content is the public-domain
Qur'an. This is a record of what was done, not a tool for other apps.*
