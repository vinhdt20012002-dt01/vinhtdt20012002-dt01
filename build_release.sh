#!/usr/bin/env bash
set -euo pipefail

echo "=== HideDevMode Build & Release Pipeline ==="
KEYSTORE_PATH="release/signed/hidedevmode-release.jks"
PROPS_PATH="release/signed/keystore.properties"

if [ ! -f "$KEYSTORE_PATH" ]; then
    echo "[1/4] Generating release signing keystore..."
    keytool -genkeypair -v \
        -keystore "$KEYSTORE_PATH" \
        -storetype JKS \
        -keyalg RSA -keysize 2048 -validity 10000 \
        -alias hidedevmode_release \
        -storepass "HideDevMode2026!" \
        -keypass "HideDevMode2026!" \
        -dname "CN=HideDevMode Release, OU=Android Engineering, O=CustomDev, L=Ho Chi Minh, ST=HCM, C=VN"
else
    echo "[1/4] Using existing signing keystore: $KEYSTORE_PATH"
fi

cat > "$PROPS_PATH" <<EOF
storeFile=../release/signed/hidedevmode-release.jks
storePassword=HideDevMode2026!
keyAlias=hidedevmode_release
keyPassword=HideDevMode2026!
EOF

echo "[2/4] Running Unit Tests..."
gradle testDebugUnitTest

echo "[3/4] Building Debug & Signed Release APKs..."
gradle assembleDebug assembleRelease

echo "[4/4] Copying APKs to release/ folders..."
cp app/build/outputs/apk/debug/app-debug.apk release/debug/HideDevMode-v1.0.0-debug.apk
cp app/build/outputs/apk/release/app-release.apk release/signed/HideDevMode-v1.0.0-release-signed.apk

echo "DONE! Artifacts ready in release/debug/ and release/signed/."
