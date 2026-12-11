# Các vấn đề & Giới hạn đã biết (KNOWN_ISSUES.md)

1. **Giới hạn môi trường build tại thời điểm bàn giao:**
   - Mã nguồn, cấu hình Gradle, keystore ký phát hành (`hidedevmode-release.jks`) và Unit Test đã hoàn thiện đầy đủ, nhưng file nhị phân `.apk` chưa được biên dịch sẵn trong gói bàn giao do môi trường sandbox không cài đặt Android SDK (`compileSdk 35`) và trình biên dịch `javac`/`gradle`.
   - **Cách xử lý:** Chạy `./build_release.sh` (Linux/macOS), `build_release.bat` (Windows), hoặc mở thư mục `HideDevMode/` bằng Android Studio để xuất cả Debug APK và Signed Release APK.

2. **Tương thích Android 15 (API 35) với lệnh `cmd appops`:**
   - Trên một số thiết bị Android 15 tùy biến sâu của nhà sản xuất (OEM), cú pháp `cmd appops query-op --user 0 android:mock_location allow` có thể yêu cầu quyền SELinux context cụ thể của `su`. Ứng dụng đã tích hợp lệnh dự phòng `appops query-op android:mock_location allow` và đọc `Settings.Secure` truyền thống.

3. **LSPosed ẩn hoàn toàn (Parasitic Mode):**
   - Trên các phiên bản LSPosed mới sử dụng chế độ ký sinh (không cài app Manager độc lập), tín hiệu `PackageManager` sẽ không tìm thấy `org.lsposed.manager`. Trong trường hợp này, ứng dụng sẽ dựa vào kiểm tra thư mục `/data/adb/lspd` (khi có Root) hoặc cơ chế tự chẩn đoán `DevModeHook`.
