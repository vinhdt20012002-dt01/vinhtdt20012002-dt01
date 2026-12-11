# HideDevMode (`com.custom.hidedevmode`)

Ứng dụng tiện ích hệ thống minh bạch dành cho thiết bị Android đã Root (**Magisk**, **KernelSU**, **APatch**), cho phép chẩn đoán môi trường Root/ADB/LSPosed và bật/tắt **Developer Options** nhanh chóng mà vẫn **bảo toàn USB Debugging (ADB) và Mock Location**.

## Tính năng chính
1. **Dashboard (Tổng quan):** Kiểm tra thời gian thực trạng thái Root, Developer Options, USB Debugging, Wireless ADB, tiến trình `adbd`, LSPosed, Mock Location, phiên bản Android và model thiết bị.
2. **System Management (Quản lý hệ thống):** Bật/tắt `development_settings_enabled` qua Root có hộp thoại xác nhận; tự động sao lưu và khôi phục trạng thái `adb_enabled`, `adb_wifi_enabled` và `appops android:mock_location` theo cấu hình người dùng.
3. **Root Management (Quản lý Root):** Kiểm tra nhị phân `su`, quyền Superuser (`uid=0`), nhà cung cấp Root (Magisk/KernelSU/APatch), thực thi lệnh kiểm tra có timeout và lưu lịch sử lệnh Shell.
4. **Guide (Hướng dẫn):** Hướng dẫn chi tiết cấu hình Magisk, KernelSU, LSPosed, quyền Root, ADB và Mock Location kèm lệnh sao chép nhanh.
5. **Settings (Cài đặt):** Hỗ trợ song ngữ **Tiếng Việt / English**, giao diện **Material Design 3 (Light / Dark / System)**, cấu hình Shell Timeout (3s/5s/10s), Log Level và thông báo lỗi.

## Nguyên tắc minh bạch & An toàn
- Không tự ý chạy lệnh thay đổi cấu hình hệ thống khi mở ứng dụng.
- Không hook, không can thiệp và không giả mạo kết quả kiểm tra bảo mật của ứng dụng ngân hàng, ví điện tử hoặc bất kỳ ứng dụng bên thứ ba nào.
- Mọi thao tác thay đổi hệ thống đều chạy bất đồng bộ trên `Dispatchers.IO` với cơ chế timeout và xác minh lại trạng thái sau khi chạy.

## Cài đặt nhanh lên điện thoại Android
1. Build APK theo hướng dẫn trong [`BUILD_GUIDE.md`](BUILD_GUIDE.md).
2. Cài đặt APK lên thiết bị:
   ```bash
   adb install -r release/signed/HideDevMode-v1.0.0-release-signed.apk
   ```
3. Mở **HideDevMode**, cấp quyền **Superuser** khi Magisk hoặc KernelSU hiển thị hộp thoại xác nhận.
