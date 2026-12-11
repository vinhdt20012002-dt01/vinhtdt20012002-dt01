# Tài liệu Kỹ thuật & Kiến trúc (TECHNICAL_DOCUMENTATION.md)

## 1. Kiến trúc tổng thể (MVVM + Clean Data Layer)
```text
UI Layer (Activity & 5 Fragments + ViewBinding)
   │  observes StateFlow / SharedFlow
   ▼
ViewModel Layer (MainViewModel)
   │  launches coroutines on viewModelScope
   ▼
Repository Layer (SystemRepository)
   ├── RootDetector (Magisk / KernelSU / APatch / su path & uid=0 check)
   ├── LSPosedDetector (PackageManager <queries> + /data/adb/lspd + Self-Hook check)
   ├── SystemSettingsInspector (Settings.Global, getprop init.svc.adbd, AppOps mock_location)
   └── RootShellExecutor (Dispatchers.IO, withTimeoutOrNull, concurrent stream readers)
```

## 2. Cơ chế hoạt động cốt lõi

### 2.1. Bật/Tắt Developer Options & Bảo toàn ADB / Mock Location
Khi người dùng xác nhận thao tác trong **System Management**:
1. **Snapshot trước khi đổi:** Đọc trạng thái `adb_enabled`, `adb_wifi_enabled` và gói ứng dụng đang giữ quyền `android:mock_location` (qua `cmd appops query-op --user 0 android:mock_location allow`).
2. **Thực thi lệnh Root:** Chạy `settings put global development_settings_enabled <0|1>` qua `su` với timeout cấu hình (mặc định 5.000 ms).
3. **Khôi phục cấu hình được bảo toàn:** Trên một số ROM tùy biến (MIUI/HyperOS, OneUI, ColorOS), việc đặt `development_settings_enabled = 0` có thể kéo theo việc tắt `adb_enabled` hoặc thu hồi AppOps Mock Location. Nếu người dùng bật tùy chọn bảo toàn, `SystemRepository` kiểm tra ngay sau đó và khôi phục `settings put global adb_enabled 1` / `cmd appops set --user 0 <pkg> android:mock_location allow`.
4. **Xác minh hậu kiểm:** Đọc lại `settings get global development_settings_enabled` để xác nhận giá trị thực tế khớp với yêu cầu.

### 2.2. Phát hiện LSPosed minh bạch
Ứng dụng kết hợp 3 tín hiệu không xâm lấn:
- **Tín hiệu 1 (Không cần Root):** Kiểm tra sự hiện diện của `org.lsposed.manager` hoặc `io.github.lsposed.manager` thông qua thẻ `<queries>` trong `AndroidManifest.xml` (tuân thủ giới hạn Package Visibility từ Android 11+).
- **Tín hiệu 2 (Khi đã cấp Root):** Kiểm tra thư mục daemon `/data/adb/lspd` và trạng thái tệp `disable` trong `/data/adb/modules/*lsposed*`.
- **Tín hiệu 3 (Tự chẩn đoán):** Nếu người dùng bật module `HideDevMode` trong LSPosed Manager, `DevModeHook` chỉ thực thi trên chính `com.custom.hidedevmode` để đánh dấu trạng thái hoạt động xác thực.
