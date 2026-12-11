@echo off
where gradle >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: 'gradle' not found in PATH. Open HideDevMode in Android Studio or install Gradle 8.9.
    exit /b 1
)
gradle %*
