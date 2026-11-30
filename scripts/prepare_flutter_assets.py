#!/usr/bin/env python3
"""Prepare local Flutter image assets in the generated build_app project."""
from __future__ import annotations

import base64
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PROJECT_DIR = (ROOT / sys.argv[1]).resolve() if len(sys.argv) > 1 else ROOT / "build_app"

SOURCE_IMAGE = ROOT / "assets" / "images" / "profile.jpg.base64"
TARGET_IMAGE = PROJECT_DIR / "assets" / "images" / "profile.jpg"
PUBSPEC = PROJECT_DIR / "pubspec.yaml"

if not SOURCE_IMAGE.is_file():
    raise SystemExit(f"File foto sumber tidak ditemukan: {SOURCE_IMAGE}")
if not PUBSPEC.is_file():
    raise SystemExit(f"pubspec.yaml tidak ditemukan: {PUBSPEC}")

encoded = "".join(SOURCE_IMAGE.read_text(encoding="ascii").split())
try:
    image_bytes = base64.b64decode(encoded, validate=True)
except Exception as exc:
    raise SystemExit(f"Data foto tidak valid: {exc}") from exc

if not image_bytes.startswith(b"\xff\xd8\xff"):
    raise SystemExit("Asset foto bukan file JPEG yang valid.")

TARGET_IMAGE.parent.mkdir(parents=True, exist_ok=True)
TARGET_IMAGE.write_bytes(image_bytes)

pubspec_text = PUBSPEC.read_text(encoding="utf-8")
asset_entry = "    - assets/images/profile.jpg"
if asset_entry not in pubspec_text:
    match = re.search(r"(?m)^flutter:\s*$", pubspec_text)
    if not match:
        raise SystemExit("Bagian 'flutter:' tidak ditemukan di pubspec.yaml.")
    pubspec_text = (
        pubspec_text[: match.end()]
        + "\n  assets:\n"
        + asset_entry
        + pubspec_text[match.end() :]
    )
    PUBSPEC.write_text(pubspec_text, encoding="utf-8")

print(f"Prepared Flutter asset: {TARGET_IMAGE}")
