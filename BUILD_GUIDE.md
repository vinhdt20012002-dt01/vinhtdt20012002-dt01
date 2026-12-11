# Hướng dẫn Build APK (BUILD_GUIDE.md)

## 1. Yêu cầu môi trường phát triển
- **IDE:** Android Studio Ladybug (2024.2.1) trở lên.
- **JDK:** Java 17 (OpenJDK 17 hoặc JetBrains Runtime 17).
- **Android SDK:** Android SDK Platform 35 (`compileSdk = 35`), Android SDK Build-Tools 35.0.0.
- **Gradle:** Gradle 8.9 + Android Gradle Plugin `8.7.3` + Kotlin `2.0.21`.

## 2. Mở dự án bằng Android Studio
1. Giải nén thư mục `HideDevMode/`.
2. Mở Android Studio → **File → Open** → chọn thư mục `HideDevMode`.
3. Chờ **Gradle Sync** tải dependencies (`androidx.*`, `material`, `de.robv.android.xposed:api:82`).
4. Để chạy Unit Tests: mở tab **Gradle** hoặc chạy:
   ```bash
   gradle testDebugUnitTest
   ```

## 3. Build Debug APK & Signed Release APK tự động
Trong thư mục gốc `HideDevMode/`, đã có sẵn chứng chỉ ký `release/signed/hidedevmode-release.jks` và script tự động:

- **Trên Linux / macOS:**
  ```bash
  chmod +x build_release.sh
  ./build_release.sh
  ```
- **Trên Windows (CMD / PowerShell):**
  ```bat
  build_release.bat
  ```

## 4. Thông tin Keystore ký bản Release
- **Đường dẫn:** `release/signed/hidedevmode-release.jks`
- **Alias:** `hidedevmode_release`
- **Thuật toán:** RSA 2048-bit (SHA256withRSA)
- **Lưu ý bảo mật:** Trước khi phát hành công khai, hãy đổi mật khẩu keystore hoặc tạo keystore riêng bằng `keytool` và cập nhật file `release/signed/keystore.properties` (không commit mật khẩu thật lên Git).
