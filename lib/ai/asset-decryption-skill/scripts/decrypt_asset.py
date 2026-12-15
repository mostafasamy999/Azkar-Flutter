#!/usr/bin/env python3
"""Decrypt a file using known AES parameters. Does not discover or guess keys."""
from __future__ import annotations

import argparse
import hashlib
import sys
from pathlib import Path

try:
    from Crypto.Cipher import AES
    from Crypto.Util.Padding import unpad
except ImportError:
    print("Missing dependency. Install with: python -m pip install pycryptodome", file=sys.stderr)
    raise SystemExit(2)


def parse_hex(value: str, label: str) -> bytes:
    try:
        return bytes.fromhex(value)
    except ValueError as exc:
        raise argparse.ArgumentTypeError(f"{label} must be valid hexadecimal") from exc


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Decrypt one file with a known AES key and documented mode/parameters."
    )
    parser.add_argument("--input", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--mode", required=True, choices=("ECB", "CBC"))
    parser.add_argument("--key-hex", required=True, help="AES key as hexadecimal (16, 24, or 32 bytes)")
    parser.add_argument("--iv-hex", help="CBC IV as hexadecimal (exactly 16 bytes; omit for ECB)")
    parser.add_argument("--padding", choices=("pkcs7", "none"), default="pkcs7")
    parser.add_argument("--overwrite", action="store_true")
    args = parser.parse_args()

    source = args.input.expanduser()
    target = args.output.expanduser()
    if not source.is_file():
        parser.error(f"input file does not exist: {source}")
    if target.exists() and not args.overwrite:
        parser.error(f"output already exists (use --overwrite to replace): {target}")

    key = parse_hex(args.key_hex, "key")
    if len(key) not in (16, 24, 32):
        parser.error("AES key must be 16, 24, or 32 bytes")
    iv = parse_hex(args.iv_hex, "IV") if args.iv_hex else None

    if args.mode == "CBC":
        if iv is None or len(iv) != AES.block_size:
            parser.error("CBC requires --iv-hex with exactly 16 bytes")
    elif iv is not None:
        parser.error("--iv-hex is not used with ECB")

    ciphertext = source.read_bytes()
    if not ciphertext or len(ciphertext) % AES.block_size:
        parser.error("ciphertext must be non-empty and a multiple of the AES block size")

    cipher = AES.new(key, AES.MODE_ECB) if args.mode == "ECB" else AES.new(key, AES.MODE_CBC, iv)
    plaintext = cipher.decrypt(ciphertext)

    if args.padding == "pkcs7":
        try:
            plaintext = unpad(plaintext, AES.block_size)
        except ValueError:
            parser.error("PKCS#7 padding validation failed; check key, mode, IV, and padding")
    elif len(plaintext) == 0:
        parser.error("decrypted output is empty")

    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_bytes(plaintext)

    print(f"Decrypted: {source} -> {target}")
    print(f"Input SHA-256:  {hashlib.sha256(ciphertext).hexdigest()}")
    print(f"Output SHA-256: {hashlib.sha256(plaintext).hexdigest()}")
    print(f"Output size: {len(plaintext)} bytes")
    print("Note: validate the output with the expected file parser or signature.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
