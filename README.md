# GBrams

<p align="center">
  <strong>Dự án nghiên cứu tích hợp & tuỳ biến giao diện bàn phím Android (Gboard × Brams × LiquidGlass)</strong><br>
  <em>Phi thương mại · Mã cầu nối mở · Không thu thập dữ liệu · Không chạy ngầm</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Android-10%2B%20(API%2029%E2%80%9336)-3DDC84?logo=android&logoColor=white" alt="Android 10+">
  <img src="https://img.shields.io/badge/Arch-arm64--v8a-007AFF" alt="arm64-v8a">
  <img src="https://img.shields.io/badge/Version-1.1.8-5856D6" alt="Version 1.1.8">
  <img src="https://img.shields.io/badge/Purpose-Research%20%26%20Personal%20Use-orange" alt="Research & Personal Use">
</p>

---

## Giới thiệu

**GBrams** là bản thử nghiệm tích hợp kỹ thuật (mod cá nhân phi thương mại) nghiên cứu khả năng kết hợp nhân xử lý ngôn ngữ của **Gboard** với hai lớp kết xuất đồ hoạ/âm thanh độc lập (**Brams 3D** và **LiquidGlass**), thống nhất trong một trung tâm cài đặt Tiếng Việt thiết kế theo triết lý **Human Interface Guidelines (HIG)**.

Dự án được phát triển phục vụ mục đích học tập, nghiên cứu kiến trúc `InputMethodService` trên Android, tối ưu hoá đồ hoạ thời gian thực và trải nghiệm gõ Tiếng Việt cá nhân.

---

## Điểm nổi bật về kỹ thuật

### 1. Kiến trúc nhân hiển thị kép (Dual Rendering Engine)
- **Chế độ phím cơ 3D (Brams Engine)**: Hỗ trợ giao diện mô phỏng phím cơ 3D, đa dạng chủ đề màu sắc, dáng phím, nắp phím tuỳ chỉnh, phản hồi lò xo vật lý, hiệu ứng ánh sáng RGB, hiệu ứng mở bàn phím và khung xem trước trực tiếp trong Cài đặt.
- **Chế độ kính lỏng (LiquidGlass Engine)**: Tích hợp lớp khúc xạ và làm mờ nền thời gian thực (tương thích cơ chế phần cứng trên Honor MagicOS và chế độ Universal Blur / RenderEffect trên các thiết bị Android phổ thông).
- **Cách ly trạng thái tuyệt đối**: Chuyển đổi tức thì giữa hai chế độ hiển thị mà không gây xung đột bộ đệm vẽ hoặc rò rỉ bộ nhớ.

### 2. Trải nghiệm gõ, Tự sửa thông minh & Âm thanh phản hồi 0ms
- **Đa ngôn ngữ linh hoạt & Nhân gõ Tiếng Việt C++**: Cho phép chọn cố định **chỉ 1 ngôn ngữ** hoặc bật **nhiều ngôn ngữ** (Việt, Anh, Trung, Nhật, Hàn, Âu, Nga, Thái, Ả Rập…), hỗ trợ đầy đủ `Telex`, `Telex đơn giản`, `VNI`, tự sửa lỗi theo vị trí chạm phím và học thói quen cá nhân ngay trên thiết bị.
- **Âm thanh phím cơ độ trễ thấp**: Xử lý qua `SoundPool` FastMixer tách biệt nhịp nhấn xuống và nhả phím, tự động đồng bộ chế độ Im lặng/Rung của hệ thống.
- **Điều khiển con trỏ trên phím cách**: Vuốt ngang để trượt con trỏ theo từng bước hoặc nhấn giữ để kích hoạt bàn di chuột 2 chiều toàn bàn phím.

### 3. Cơ chế chỉ chạy khi mở bàn phím (Zero-Background Power Saving)
- **Không hoạt động nền**: Vô hiệu hoá toàn bộ tiến trình huấn luyện học máy chạy ngầm (`:train`), dịch vụ thu thập số liệu định kỳ (`:primes_lifeboat`, `Phenotype`, `DailyPing`) và các tác vụ `JobScheduler` / `WorkManager` đánh thức máy khi nghỉ.
- **Đóng băng tức thì khi ẩn bàn phím**: Ngay khi cửa sổ bàn phím đóng (`onWindowHidden`), toàn bộ cảm biến màu nền, bộ đếm khung hình `Choreographer`, luồng âm thanh chờ và bộ nhớ đệm tạm thời được giải phóng về mức **0% CPU / 0 FPS**, trong khi kết nối `BIND_INPUT_METHOD` chuẩn của hệ điều hành vẫn giữ nguyên để gọi bàn phím lên tức thì không độ trễ.

---

## Yêu cầu hệ thống & Cài đặt

- **Hệ điều hành**: Android 10 trở lên (`API 29+`, hỗ trợ đầy đủ Android 14 / 15 / 16 và căn lề trang 16KB).
- **Kiến trúc CPU**: `arm64-v8a` (64-bit).
- **Cài đặt**:
  1. Tải gói `.apk` tại mục [Releases](https://github.com/hungnq131193-ux/GBrams/releases).
  2. Cài đặt tệp APK, mở ứng dụng **GBrams**, kích hoạt trong **Cài đặt hệ thống → Quản lý chung / Hệ thống → Bàn phím trên màn hình** và chọn **GBrams** làm phương thức nhập mặc định.
  3. Ứng dụng hỗ trợ kiểm tra phiên bản mới trực tiếp từ GitHub Releases kèm xác thực toàn vẹn mã băm **SHA-256** trước khi cài đặt.

---

## Cấu trúc mã nguồn & Kiểm định tự động

Kho lưu trữ này chứa mã nguồn cầu nối tích hợp (`src/`, `src_liquid/`, `src_root/`), trình vá nhị phân AXML xác định (`patch_clean_axml.py`), bộ kiểm thử đơn vị trên JVM (`TestCleanBrams.java`) và quy trình đóng gói/kiểm định tự động:

```bash
# Biên dịch mã cầu nối, chạy bộ kiểm thử đơn vị JVM và đóng gói APK
python3 -B build_clean_apk.py

# Chạy 9 cổng kiểm định tự động (zipalign 16KB, chữ ký v2+v3, AXML, tài nguyên, D8 & ART ClassLinker)
python3 -B verify_clean_apk.py
```

### Quy trình phát hành CI/CD
1. Cập nhật số phiên bản trong tệp `VERSION` và ghi chú thay đổi ở đầu tệp `CHANGELOG.md`.
2. Đẩy lên nhánh `main` (hoặc tạo thẻ `vX.Y.Z`): GitHub Actions sẽ tự động biên dịch, chạy toàn bộ bài kiểm thử đơn vị + 9 cổng kiểm định APK, ký số và tạo bản phát hành trên **GitHub Releases**.

---

## Tuyên bố pháp lý & Miễn trừ trách nhiệm (Legal Disclaimer)

> **Vui lòng đọc kỹ trước khi tải xuống, biên dịch hoặc sử dụng bất kỳ tệp nào trong kho lưu trữ này.**

### 1. Không liên kết & Quyền sở hữu nhãn hiệu (Non-Affiliation & Trademarks)
- **GBrams** là dự án nghiên cứu cá nhân độc lập, **KHÔNG** trực thuộc, **KHÔNG** được tài trợ, phê duyệt, uỷ quyền hay liên kết dưới bất kỳ hình thức nào với **Google LLC**, **Brams** (nhà phát triển Brams Keyboard), **Apple Inc.**, **Samsung Electronics Co., Ltd.**, **Honor Device Co., Ltd.** hoặc bất kỳ công ty con/đối tác nào của các tổ chức nêu trên.
- Tên gọi **Gboard**, **Android**, **Brams**, **Apple**, **Samsung**, **Honor**, **MagicOS** cùng các nhãn hiệu, biểu trưng và tài sản trí tuệ liên quan thuộc quyền sở hữu hợp pháp của từng chủ sở hữu tương ứng. Mọi sự đề cập trong tài liệu này chỉ mang tính chất mô tả kỹ thuật định danh (nominative fair use) nhằm giải thích khả năng tương thích của bản nghiên cứu.

### 2. Mục đích học thuật, nghiên cứu tương thích & sử dụng cá nhân phi thương mại
- Toàn bộ mã nguồn cầu nối và công cụ trong kho lưu trữ này được chia sẻ **duy nhất cho mục đích nghiên cứu kỹ thuật, học tập kiến trúc hệ thống nhập liệu Android (interoperability research) và sử dụng cá nhân phi thương mại**.
- Dự án **hoàn toàn miễn phí**, **không chứa quảng cáo**, **không thu phí dưới mọi hình thức**, **không mua bán hay phân phối thương mại** và **không thu thập, lưu trữ hay truyền tải dữ liệu gõ phím cá nhân** của người dùng về bất kỳ máy chủ bên thứ ba nào.
- Người dùng yêu thích các tính năng gốc được khuyến khích tải xuống và ủng hộ trực tiếp các nhà phát triển chính thức của **Gboard** và **Brams Keyboard** trên cửa hàng ứng dụng chính thống (Google Play / App Store).

### 3. Cung cấp nguyên trạng & Tự chịu trách nhiệm (No Warranty & Limitation of Liability)
- Phần mềm và tài liệu được cung cấp **“NGUYÊN TRẠNG” ("AS IS")**, không kèm theo bất kỳ cam kết hay bảo đảm nào (dù rõ ràng hay ngụ ý) về tính ổn định, độ chính xác hoặc sự phù hợp cho một mục đích cụ thể.
- Tác giả kho lưu trữ không chịu trách nhiệm pháp lý đối với bất kỳ thiệt hại trực tiếp, gián tiếp, sự cố dữ liệu hoặc rủi ro phần mềm nào phát sinh từ việc cài đặt, sửa đổi hoặc sử dụng dự án này. Người dùng tự chịu hoàn toàn trách nhiệm tuân thủ pháp luật sở tại khi tải về và sử dụng trên thiết bị cá nhân của mình.

### 4. Quyền sở hữu trí tuệ & Liên hệ gỡ bỏ (Copyright / Takedown Notice)
- Dự án tôn trọng tuyệt đối quyền sở hữu trí tuệ của các tác giả và đơn vị phát triển phần mềm gốc.
- *English Notice*: **GBrams** is an independent, non-commercial, educational interoperability research project and is **not** affiliated with, endorsed by, or sponsored by Google LLC, Brams, Apple Inc., Samsung, Honor, or any third-party trademark owners. All trademarks and copyrights belong to their respective owners. Nothing in this repository is intended to infringe upon any intellectual property rights or compete commercially with upstream products. If you are a copyright or trademark holder and believe that any content in this repository raises a legitimate legal or intellectual property concern, please open an Issue in this repository so the maintainer can review and promptly remove or address the material in good faith.
