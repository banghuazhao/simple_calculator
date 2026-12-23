#!/usr/bin/env bash
#
# Build a production release with the real AdMob ad unit IDs injected.
#
# Debug builds (`flutter run`) automatically use Google's test ad IDs, so they
# need no flags. Release builds must inject the git-ignored production IDs from
# ad_ids.release.json via --dart-define-from-file.
#
# Usage:
#   scripts/build_release.sh apk            # Android APK
#   scripts/build_release.sh appbundle      # Android App Bundle (Play Store)
#   scripts/build_release.sh ipa            # iOS archive
#
# Any extra args are forwarded to `flutter build`, e.g.:
#   scripts/build_release.sh appbundle --build-number=29
set -euo pipefail

cd "$(dirname "$0")/.."

TARGET="${1:-appbundle}"
shift || true

ID_FILE="ad_ids.release.json"
if [[ ! -f "$ID_FILE" ]]; then
  echo "❌ $ID_FILE not found."
  echo "   Copy ad_ids.release.example.json to $ID_FILE and fill in your real AdMob IDs."
  exit 1
fi

# Flutter does not pass dart-defines on to Xcode as build settings, so the app ID
# that Info.plist needs reaches Release.xcconfig through a git-ignored file.
IOS_APP=""
case "$TARGET" in
  ipa) IOS_APP="build/ios/archive/Runner.xcarchive/Products/Applications/Runner.app" ;;
  ios) IOS_APP="build/ios/iphoneos/Runner.app" ;;
esac
if [[ -n "$IOS_APP" ]]; then
  IOS_APP_ID="$(plutil -extract ADMOB_APP_ID_IOS raw -o - "$ID_FILE")"
  echo "ADMOB_APP_ID_IOS = $IOS_APP_ID" > ios/Flutter/AdIds.xcconfig
fi

echo "🚀 flutter build $TARGET --release --dart-define-from-file=$ID_FILE $*"
flutter build "$TARGET" --release --dart-define-from-file="$ID_FILE" "$@"

if [[ -n "$IOS_APP" ]] &&
   [[ "$(plutil -extract GADApplicationIdentifier raw -o - "$IOS_APP/Info.plist")" != "$IOS_APP_ID" ]]; then
  echo "❌ $IOS_APP does not carry the production AdMob app ID."
  exit 1
fi
