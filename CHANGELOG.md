# Lịch sử thay đổi (CHANGELOG.md)

## [1.0.0] - 2026-12-11
### Added
- Kiến trúc **MVVM + Repository** hoàn chỉnh với Kotlin Coroutines & `StateFlow`.
- Giao diện **Material Design 3** với 5 màn hình chức năng: **Dashboard**, **System Management**, **Root Management**, **Guide**, **Settings**.
- Hỗ trợ chuyển đổi trực tiếp **Dark Mode / Light Mode / System** và song ngữ **Tiếng Việt / English**.
- Cơ chế thực thi lệnh Root (`RootShellExecutor`) chạy trên `Dispatchers.IO`, hỗ trợ cấu hình **Timeout** (3s/5s/10s), đọc song song `stdout`/`stderr` chống deadlock, hủy tiến trình cưỡng bức khi quá hạn và lưu **Lịch sử lệnh Shell**.
- Cơ chế **Snapshot & Restore** bảo toàn `adb_enabled`, `adb_wifi_enabled` và quyền `android:mock_location` (AppOps) sau khi bật/tắt Developer Options.
- Hộp thoại xác nhận (`MaterialAlertDialogBuilder`) trước mọi thao tác ghi cấu hình hệ thống.
- Hệ thống Unit Test (`RootAndRepositoryTest.kt` & `FakeShellExecutor.kt`) và script đóng gói Release APK có chữ ký số (`build_release.sh`, `build_release.bat`).

### Changed & Fixed (So với mã nguồn v0.1 ban đầu)
- **Bảo mật & Tuân thủ:** Loại bỏ hoàn toàn hành vi hook các ứng dụng bên thứ ba trong `DevModeHook.kt`. Chuyển `DevModeHook` thành module tự chẩn đoán minh bạch chỉ giới hạn trong `com.custom.hidedevmode`.
- **Khắc phục ANR:** Di chuyển toàn bộ tác vụ `su` khỏi Main Thread sang `Dispatchers.IO`.
- **Khắc phục lỗi Gradle & Manifest:** Bổ sung Version Catalog (`libs.versions.toml`), khai báo `<queries>` cho Android 11+ (API 30–35), icon ứng dụng và `signingConfigs` cho bản Release.
