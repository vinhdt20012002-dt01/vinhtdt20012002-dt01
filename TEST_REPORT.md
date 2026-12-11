# Báo cáo Kiểm thử Phần mềm (TEST_REPORT.md)

## 1. Phân loại môi trường kiểm thử
Do môi trường tạo mã nguồn hiện tại là sandbox không cài đặt Android SDK (`javac`/`gradle`/`adb`) và không kết nối thiết bị Android vật lý hay Emulator, trạng thái kiểm thử được phân tách trung thực theo 4 cấp độ:

| Cấp độ kiểm thử | Trạng thái | Chi tiết thực hiện |
| :--- | :---: | :--- |
| **Static & Resource Verification** | **PASS** | Kiểm tra cú pháp toàn bộ file XML (`AndroidManifest.xml`, layouts, strings, colors, themes, arrays, menu), kiểm tra tính nhất quán Package Name, SDK targets và cấu hình ký. |
| **Unit Testing (JUnit4 + Coroutines Test)** | **READY (Code Complete)** | Đã viết đầy đủ bộ kiểm thử `RootAndRepositoryTest.kt` + `FakeShellExecutor.kt`. Cần chạy `gradle testDebugUnitTest` trong môi trường có JDK + Android SDK. |
| **Emulator Testing** | **PENDING** | Chưa thực hiện (không có Android Emulator trong sandbox). |
| **Physical Device Testing** | **PENDING** | Chưa thực hiện (không có thiết bị vật lý Magisk/KernelSU kết nối qua `adb`). |

## 2. Ma trận 15 Kịch bản Kiểm thử (Test Matrix)

| ID | Kịch bản kiểm thử | Unit Test Coverage | Kết quả thực tế trên thiết bị |
| :---: | :--- | :---: | :---: |
| TC-01 | Điện thoại chưa Root (không có `su`) | `testCase01_unrootedDevice` | PENDING DEVICE TEST |
| TC-02 | Điện thoại đã Root bằng Magisk | `testCase02_magiskRootedDevice` | PENDING DEVICE TEST |
| TC-03 | Điện thoại đã Root bằng KernelSU | `testCase03_kernelSuRootedDevice` | PENDING DEVICE TEST |
| TC-04 | Chưa cài LSPosed | Covered in `LSPosedDetector` | PENDING DEVICE TEST |
| TC-05 | Đã cài LSPosed (self-diagnostic / `/data/adb/lspd`) | Covered in `LSPosedDetector` | PENDING DEVICE TEST |
| TC-06 | Không cấp quyền Superuser | `testCase06_14_superuserDenied` | PENDING DEVICE TEST |
| TC-07 | Cấp quyền Superuser thành công (`uid=0`) | `testCase02_magiskRootedDevice` | PENDING DEVICE TEST |
| TC-08 | Bật Developer Options (`development_settings_enabled = 1`) | `testCase08_09_10_11...` | PENDING DEVICE TEST |
| TC-09 | Tắt Developer Options (`development_settings_enabled = 0`) | `testCase08_09_10_11...` | PENDING DEVICE TEST |
| TC-10 | ADB đang bật & bảo toàn ADB sau khi tắt Dev Options | `testCase08_09_10_11...` | PENDING DEVICE TEST |
| TC-11 | ADB đang tắt (không tự ý bật ADB trái cấu hình) | Covered in `SystemRepository` | PENDING DEVICE TEST |
| TC-12 | Không thể thực thi lệnh Root (`IOException` / exit != 0) | `testCase01_unrootedDevice` | PENDING DEVICE TEST |
| TC-13 | Lệnh Root bị timeout (`destroyForcibly`) | `testCase13_rootCommandTimeout` | PENDING DEVICE TEST |
| TC-14 | Người dùng từ chối quyền Root trên hộp thoại Magisk/KSU | `testCase06_14_superuserDenied` | PENDING DEVICE TEST |
| TC-15 | Khởi động lại ứng dụng sau khi thay đổi cấu hình | Covered in `PreferencesManager` & `onResume` | PENDING DEVICE TEST |
