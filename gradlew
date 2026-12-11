#!/bin/sh
echo "Note: Run 'gradle assembleDebug assembleRelease' or open this project in Android Studio Hedgehog/Koala/Ladybug+ to auto-provision Gradle 8.9 wrapper JAR."
if command -v gradle >/dev/null 2>&1; then
    exec gradle "$@"
else
    echo "ERROR: 'gradle' not found in PATH. Please open HideDevMode/ in Android Studio or install Gradle 8.9."
    exit 1
fi
