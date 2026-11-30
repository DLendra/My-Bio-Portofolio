#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

if ! command -v flutter >/dev/null 2>&1; then
  echo "Flutter SDK belum ditemukan. Install Flutter dan Android SDK terlebih dahulu." >&2
  exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "Python 3 diperlukan untuk menyiapkan asset foto." >&2
  exit 1
fi

flutter create --platforms=android --org id.dionnalendra --project-name my_bio_app build_app
cp lib/main.dart build_app/lib/main.dart
python3 scripts/prepare_flutter_assets.py build_app

(
  cd build_app
  flutter pub get
  flutter build apk --release
)

echo
echo "APK berhasil dibuat di: build_app/build/app/outputs/flutter-apk/app-release.apk"
