# GBrams

Bàn phím GBrams kết hợp chuẩn giao diện **Apple Human Interface Guidelines (HIG)** với 2 nhân hiển thị độc lập:
- **Brams 3D Mechanical**: 236 chủ đề, 18 dáng phím cơ 3D, **83 nắp phím tuỳ chỉnh 3D** (`Shift`, `?123`, `Enter`, `Xoá`), 14 switch âm thanh 0ms, 13 hiệu ứng RGB, tự động Sáng/Tối theo hệ thống và khung xem trước trực tiếp ghim đầu trang.
- **LiquidGboard 18.6.3 (v1.02)**: nhân kính lỏng `com.liquidglass.kb` nguyên bản (tương thích Honor MagicOS & Universal Blur).
- **Tối ưu tiết kiệm pin toàn diện**, **Tiếng Việt Telex chuẩn** & **Tự động kiểm tra cập nhật trực tiếp từ GitHub Releases**.

## Quy trình phát hành phiên bản mới
1. Cập nhật số phiên bản trong tệp `VERSION` (ví dụ `1.0.4`) và ghi chú thay đổi ở đầu tệp `CHANGELOG.md`.
2. Đẩy mã nguồn lên nhánh `main` (hoặc gắn thẻ `v1.0.4`): GitHub Actions sẽ tự động biên dịch, chạy kiểm thử 9 cổng, ký số APK và phát hành trên **GitHub Releases**.
3. Khi người dùng mở ứng dụng **GBrams**, popup cập nhật sẽ tự động thông báo, kiểm tra toàn vẹn SHA-256 và cài đặt trực tiếp.
