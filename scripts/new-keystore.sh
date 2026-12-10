#!/usr/bin/env bash
# Creates the Android release signing key and prints what to paste into GitHub secrets.
# Run once. Keep phonebridge-release.keystore somewhere safe and backed up: if you lose it you can never
# publish an update that installs over the old app. Never commit it.
set -euo pipefail
out="${1:-phonebridge-release.keystore}"
[ -e "$out" ] && { echo "$out already exists; refusing to overwrite."; exit 1; }
read -r -s -p "Choose a keystore password (16+ characters): " pass; echo
keytool -genkeypair -v -keystore "$out" -alias phonebridge -keyalg RSA -keysize 4096 -validity 10000 \
  -storepass "$pass" -keypass "$pass" -dname "CN=PhoneBridge"
echo
echo "Add these four GitHub secrets (Settings > Secrets and variables > Actions):"
echo "  ANDROID_KEYSTORE_BASE64    = $(base64 -w0 "$out" | cut -c1-24)...  (run: base64 -w0 $out)"
echo "  ANDROID_KEYSTORE_PASSWORD  = the password you just typed"
echo "  ANDROID_KEY_ALIAS          = phonebridge"
echo "  ANDROID_KEY_PASSWORD       = the same password"
