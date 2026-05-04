#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$PROJECT_DIR/release-apk"
APK_SOURCE="$PROJECT_DIR/build/app/outputs/flutter-apk/app-release.apk"
APK_TARGET="$OUTPUT_DIR/open_wearable-release.apk"

if ! command -v flutter >/dev/null 2>&1; then
  echo "Hata: flutter komutu bulunamadi."
  echo "Flutter SDK'nin PATH icinde oldugundan emin olun."
  exit 1
fi

cd "$PROJECT_DIR"

echo "Flutter bagimliliklari kontrol ediliyor..."
flutter pub get

echo "Android release APK olusturuluyor..."
flutter build apk --release

if [[ ! -f "$APK_SOURCE" ]]; then
  echo "Hata: APK olusturuldu fakat beklenen dosya bulunamadi:"
  echo "  $APK_SOURCE"
  exit 1
fi

mkdir -p "$OUTPUT_DIR"
cp "$APK_SOURCE" "$APK_TARGET"

echo
echo "APK hazir."
echo "Konum: $APK_TARGET"
