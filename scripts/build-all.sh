#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="$(tr -d '[:space:]' < "$ROOT/VERSION")"

if [[ ! -f "$ROOT/desktop/package.json" || ! -f "$ROOT/android/package.json" ]]; then
  echo "Desktop and Android submodules are not initialized. See SETUP.md." >&2
  exit 1
fi

# Gradle reads VERSION from the Android repository root.
cp "$ROOT/VERSION" "$ROOT/android/VERSION"

( cd "$ROOT/desktop" && npm install && npm test && npm run dist -- --config.extraMetadata.version="$VERSION" )
( cd "$ROOT/android" && npm install && cd android && ./gradlew testDebugUnitTest assembleRelease bundleRelease )

mkdir -p "$ROOT/out/desktop" "$ROOT/out/android"
cp "$ROOT/desktop/dist/"*.rpm "$ROOT/out/desktop/"
cp "$ROOT/android/android/app/build/outputs/apk/release/"*.apk "$ROOT/out/android/PhoneBridge-$VERSION.apk"
cp "$ROOT/android/android/app/build/outputs/bundle/release/"*.aab "$ROOT/out/android/PhoneBridge-$VERSION.aab"
(cd "$ROOT/out" && find desktop android -type f -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS.txt)
echo "Build complete: $ROOT/out"
