---
name: asset-decryption
description: Analyze and decrypt files/assets when the user owns them or is authorized to access them. Use for encrypted images, documents, game/app assets, backups, and other files when the format or cryptographic parameters are known or can be established from authorized documentation or source code.
---

# Asset Decryption Skill

Help the user inspect and, when authorized, decrypt files they own or are permitted to access.

## Safety and scope

- Work only on files the user owns or is explicitly authorized to inspect/decrypt.
- Do not build or adapt workflows intended to defeat a third party's access controls, DRM, licensing checks, subscription gates, or proprietary content protection.
- Do not extract secrets from third-party applications, accounts, devices, or services.
- If the requested workflow appears to bypass a third-party protection mechanism, stop before implementing the bypass. Offer help with the user's own file format, documented export, vendor-provided recovery, or a test fixture instead.
- Never overwrite originals. Write decrypted output to a separate directory and preserve a manifest of inputs and parameters.
- Do not print secret keys, passwords, tokens, or IVs into logs. Accept secrets through environment variables or secure prompts where practical.

## Workflow

1. **Clarify authorization and goal**
   - Confirm the files are the user's or that they have permission to decrypt them.
   - Ask what output they expect (PNG, JPEG, PDF, ZIP, audio, etc.).
   - If the user has not supplied the algorithm/format, do not guess that a file is AES-encrypted merely because it looks binary.

2. **Inventory files without modifying them**
   - List filenames, sizes, extensions, and hashes.
   - Inspect file signatures/magic bytes and metadata.
   - Identify whether the files are compressed, archived, encoded, encrypted, or simply use a nonstandard extension.
   - Work on copies.

3. **Establish the format**
   - Prefer documentation, source code the user owns, configuration files, or a known test vector.
   - Record cipher, mode, key source, IV/nonce, authentication tag, padding, byte order, and any header/nonce layout.
   - Treat key derivation as a separate step. Record the KDF, salt, iteration count, digest, and output length.
   - Never infer or brute-force passwords/keys. Ask the user for the authorized key or documented derivation inputs.

4. **Decrypt conservatively**
   - Start with one test file.
   - Use authenticated modes (such as AES-GCM) where the format supports them.
   - For CBC/ECB, require the exact mode and padding details. ECB is generally unsuitable for new designs.
   - Validate output using file signatures and a real parser/decoder, not just the filename.
   - If validation fails, stop and report which parameters are unknown; do not launch broad key/password guessing.

5. **Batch process only after validation**
   - Preserve relative paths and original files.
   - Write to a separate output directory.
   - Produce a CSV or JSON manifest containing source path, output path, status, detected type, and non-secret parameters. Never include keys or passwords.
   - Report failures individually and do not silently skip files.

6. **Explain the result**
   - Summarize the identified format and the evidence.
   - Distinguish confirmed facts from assumptions.
   - Include reproducible commands and dependency versions.
   - Explain security weaknesses and recommend authenticated encryption and proper key management for formats the user is designing.

## Script usage

The bundled helper supports AES-ECB and AES-CBC when the user already knows the key and parameters. It does not discover keys, crack passwords, bypass app protections, or infer proprietary schemes.

Check dependencies:

```bash
python -m pip install pycryptodome
```

Decrypt one file (AES-CBC example):

```bash
python scripts/decrypt_asset.py \
  --input ./encrypted/asset.bin \
  --output ./decrypted/asset.png \
  --mode CBC \
  --key-hex "$ASSET_KEY_HEX" \
  --iv-hex "$ASSET_IV_HEX" \
  --padding pkcs7
```

AES-ECB example (only for an existing, documented format):

```bash
python scripts/decrypt_asset.py \
  --input ./encrypted/asset.bin \
  --output ./decrypted/asset.png \
  --mode ECB \
  --key-hex "$ASSET_KEY_HEX" \
  --padding pkcs7
```

The script never modifies the input. It refuses to overwrite an existing output unless `--overwrite` is supplied.
