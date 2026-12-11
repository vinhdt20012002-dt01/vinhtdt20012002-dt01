@echo off
setlocal
echo === HideDevMode Build & Release Pipeline ===
if not exist "release\signed\hidedevmode-release.jks" (
    keytool -genkeypair -v -keystore release\signed\hidedevmode-release.jks -storetype JKS -keyalg RSA -keysize 2048 -validity 10000 -alias hidedevmode_release -storepass HideDevMode2026! -keypass HideDevMode2026! -dname "CN=HideDevMode Release, OU=Android Engineering, O=CustomDev, L=Ho Chi Minh, ST=HCM, C=VN"
)
(
echo storeFile=../release/signed/hidedevmode-release.jks
echo storePassword=HideDevMode2026!
echo keyAlias=hidedevmode_release
echo keyPassword=HideDevMode2026!
) > release\signed\keystore.properties

call gradle testDebugUnitTest assembleDebug assembleRelease
copy /Y app\build\outputs\apk\debug\app-debug.apk release\debug\HideDevMode-v1.0.0-debug.apk
copy /Y app\build\outputs\apk\release\app-release.apk release\signed\HideDevMode-v1.0.0-release-signed.apk
echo DONE!
