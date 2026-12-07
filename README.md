# GBrams

<p align="center">
  <strong>Dự án nghiên cứu tích hợp & tuỳ biến giao diện bàn phím Android (Gboard × Brams 3D × LiquidGlass)</strong><br>
  <em>Miễn phí 100% · Không quảng cáo · Không thu thập dữ liệu · Không chạy ngầm</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Android-10%2B%20(API%2029%E2%80%9336)-3DDC84?logo=android&logoColor=white" alt="Android 10+">
  <img src="https://img.shields.io/badge/Arch-arm64--v8a-007AFF" alt="arm64-v8a">
  <img src="https://img.shields.io/badge/Version-1.2.6-5856D6" alt="Version 1.2.6">
  <img src="https://img.shields.io/badge/Donate-MBBank%20VietQR-FF9500" alt="MBBank VietQR">
</p>

---

## Giới thiệu

**GBrams** là bản thử nghiệm tích hợp kỹ thuật (mod cá nhân phi thương mại) nghiên cứu khả năng kết hợp nhân xử lý ngôn ngữ của **Gboard** với ba chế độ hiển thị độc lập (**Brams 3D**, **LiquidGlass** và **Gboard gốc**), thống nhất trong một trung tâm cài đặt Tiếng Việt duy nhất thiết kế theo chuẩn **Apple Human Interface Guidelines (HIG)** mượt 120Hz.

Dự án được phát triển phục vụ mục đích học tập, nghiên cứu kiến trúc `InputMethodService` trên Android, tối ưu hoá đồ hoạ thời gian thực và trải nghiệm gõ Tiếng Việt cá nhân.

---

## Điểm nổi bật về kỹ thuật

### 1. Kiến trúc 3 chế độ giao diện độc lập (`Brams` · `Liquid` · `Gboard`)
- **Chế độ phím cơ 3D (`Brams Engine`)**: Mô phỏng phím cơ 3D với 236 chủ đề màu sắc, 18 dáng nắp phím, 83 nắp phím nghệ thuật tuỳ chỉnh, lò xo đàn hồi vật lý, 13 hiệu ứng ánh sáng RGB, hiệu ứng sập nắp phím khi mở và khung xem trước trực tiếp ngay trong Cài đặt.
- **Chế độ kính lỏng (`LiquidGlass Engine`)**: Tích hợp lớp khúc xạ thấu kính và làm mờ nền thời gian thực (hỗ trợ cơ chế phần cứng trên Honor MagicOS và Universal Blur / `RenderEffect` kèm ánh sáng RGB xuyên mặt kính trên các thiết bị Android phổ thông).
- **Chế độ nguyên bản (`Gboard Stock`)**: Hỗ trợ giao diện Material 3 tinh gọn (**Theo hệ thống**, **Sáng**, **Tối**), tuỳ chọn viền phím, màu linh hoạt hệ thống (Android 12+) và mở khoá trọn vẹn 13 hiệu ứng ánh sáng LED RGB / đổi màu phím nhấn / hắt sáng cạnh phím.
- **Chế độ Phím trống toàn diện (`Blank Keys`)**: Ẩn sạch 100% chữ cái, số, ký hiệu phụ, nhãn phím cách và mọi biểu tượng phím chức năng trên cả 3 chế độ hiển thị dành cho người thích bàn phím tối giản hoặc luyện gõ mù (vẫn giữ nguyên thanh gợi ý từ, thanh công cụ và bảng Emoji / Bảng nhớ tạm).

### 2. Trải nghiệm gõ Tiếng Việt C++, Học thói quen & Âm thanh 0ms
- **Nhân gõ Tiếng Việt C++ & Đa ngôn ngữ linh hoạt**: Hỗ trợ chọn cố định **1 ngôn ngữ** hoặc bật **nhiều ngôn ngữ**, đầy đủ `Telex`, `Telex đơn giản`, `VNI`, bỏ dấu tự do, khôi phục tổ hợp âm tiết sau khi xoá dấu cách, tự tách từ dính dấu cách (`Viterbi`), gõ tắt đồng bộ và học thói quen từ vựng cá nhân ngay trên thiết bị (hỗ trợ Sao lưu / Khôi phục `.json` và bảo toàn nguyên tử khi cập nhật OTA từ GitHub).
- **Âm thanh 14 dòng switch cơ học độ trễ 0ms**: Xử lý qua `SoundPool` FastMixer tách biệt nhịp nhấn xuống và nhả phím (231 mẫu âm WAV), tự động đồng bộ chế độ Im lặng / Rung của hệ thống.
- **Điều khiển con trỏ thông minh trên phím cách**: Vuốt ngang nhanh để đổi ngôn ngữ hoặc trượt thước con trỏ theo từng ký tự, nhấn giữ `350ms` để mở bàn di chuột 2 chiều toàn bàn phím.

### 3. Cơ chế chỉ chạy khi mở bàn phím (Zero-Background Power Saving)
- **Không hoạt động nền**: Vô hiệu hoá toàn bộ tiến trình huấn luyện học máy chạy ngầm (`:train`), dịch vụ thu thập số liệu định kỳ (`:primes_lifeboat`, `Phenotype`, `DailyPing`) và các tác vụ `JobScheduler` / `WorkManager` đánh thức máy khi nghỉ.
- **Đóng băng tức thì khi ẩn bàn phím**: Ngay khi cửa sổ bàn phím đóng (`onWindowHidden`), toàn bộ cảm biến màu nền, bộ đếm khung hình `Choreographer`, luồng âm thanh chờ và bộ nhớ đệm tạm thời được giải phóng về mức **0% CPU / 0 FPS**, trong khi kết nối `BIND_INPUT_METHOD` chuẩn của hệ điều hành vẫn giữ nguyên để gọi bàn phím lên tức thì không độ trễ.

---

## Yêu cầu hệ thống & Cài đặt

- **Hệ điều hành**: Android 10 trở lên (`API 29+`, hỗ trợ đầy đủ Android 14 / 15 / 16 và căn lề trang 16KB).
- **Kiến trúc CPU**: `arm64-v8a` (64-bit).
- **Cài đặt**:
  1. Tải gói `.apk` mới nhất tại mục [Releases](https://github.com/hungnq131193-ux/GBrams/releases).
  2. Cài đặt tệp APK, mở ứng dụng **GBrams**, kích hoạt trong **Cài đặt hệ thống → Quản lý chung / Hệ thống → Bàn phím trên màn hình** và chọn **GBrams** làm phương thức nhập mặc định.
  3. Ứng dụng hỗ trợ kiểm tra và tải bản cập nhật mới trực tiếp từ GitHub Releases kèm xác thực toàn vẹn mã băm **SHA-256** trước khi cài đặt.

---

## ☕ Ủng hộ tác giả — Trạm Tiếp Caffeine

**GBrams** hoàn toàn miễn phí, **0 quảng cáo**, **0 theo dõi dữ liệu** và tự ngủ đông **0% pin** khi đóng bàn phím — chỉ có tác giả là thức đêm gõ code, dẹp bug và tối ưu từng khung hình 120Hz bằng cà phê đen.

Nếu bàn phím giúp bạn nhắn tin mượt hơn, tán crush dính hơn hay chat công việc đỡ sai chính tả hơn, bạn có thể mời tác giả một ly cà phê tiếp sức ngay trong mục **Ủng hộ tác giả (☕)** của ứng dụng hoặc quét mã **VietQR** bên dưới:

<p align="center">
  <img src="docs/donate-mbbank-qr.png" width="340" alt="MBBank VietQR - NGUYEN QUOC HUNG - 89988889993">
</p>

<div align="center">

| Ngân hàng | Số tài khoản | Chủ tài khoản | Thực đơn tiếp sức gợi ý |
| :--- | :--- | :--- | :--- |
| **MBBank** *(Ngân hàng Quân đội)* | **`89988889993`** | **NGUYEN QUOC HUNG** | ☕ Cà phê đen · 🧋 Trà sữa · 🍜 Phở tái lăn |

</div>

> **Cam kết 3 không**: **Không quảng cáo** · **Không khoá tính năng đòi phí** · **Không buồn nếu bạn chỉ ghé ngắm mã QR cho vui rồi đi ra**. Mọi sự ủng hộ đều hoàn toàn tự nguyện để tiếp thêm năng lượng duy trì dự án; toàn bộ tính năng của GBrams luôn mở 100% cho tất cả mọi người!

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
- Toàn bộ mã nguồn cầu nối và công cụ trong kho lưu trữ này được chia sẻ **cho mục đích nghiên cứu kỹ thuật, học tập kiến trúc hệ thống nhập liệu Android (interoperability research) và sử dụng cá nhân phi thương mại**.
- Dự án **hoàn toàn miễn phí**, **không chứa quảng cáo**, **không bán bản quyền hay khoá tính năng trả phí (no paywalls / no commercial licensing)** và **không thu thập, lưu trữ hay truyền tải dữ liệu gõ phím cá nhân** của người dùng về bất kỳ máy chủ bên thứ ba nào. Mục mời cà phê (nếu có) chỉ là hình thức cảm ơn tự nguyện dành cho thời gian nghiên cứu cá nhân của người duy trì kho lưu trữ, không gắn với bất kỳ giao dịch mua bán phần mềm hay quyền lợi thương mại nào.
- Người dùng yêu thích các tính năng gốc được khuyến khích tải xuống và ủng hộ trực tiếp các nhà phát triển chính thức của **Gboard** và **Brams Keyboard** trên cửa hàng ứng dụng chính thống (Google Play / App Store).

### 3. Cung cấp nguyên trạng & Tự chịu trách nhiệm (No Warranty & Limitation of Liability)
- Phần mềm và tài liệu được cung cấp **“NGUYÊN TRẠNG” ("AS IS")**, không kèm theo bất kỳ cam kết hay bảo đảm nào (dù rõ ràng hay ngụ ý) về tính ổn định, độ chính xác hoặc sự phù hợp cho một mục đích cụ thể.
- Tác giả kho lưu trữ không chịu trách nhiệm pháp lý đối với bất kỳ thiệt hại trực tiếp, gián tiếp, sự cố dữ liệu hoặc rủi ro phần mềm nào phát sinh từ việc cài đặt, sửa đổi hoặc sử dụng dự án này. Người dùng tự chịu hoàn toàn trách nhiệm tuân thủ pháp luật sở tại khi tải về và sử dụng trên thiết bị cá nhân của mình.

### 4. Quyền sở hữu trí tuệ & Liên hệ gỡ bỏ (Copyright / Takedown Notice)
- Dự án tôn trọng tuyệt đối quyền sở hữu trí tuệ của các tác giả và đơn vị phát triển phần mềm gốc.
- *English Notice*: **GBrams** is an independent, free, non-commercial, educational interoperability research project and is **not** affiliated with, endorsed by, or sponsored by Google LLC, Brams, Apple Inc., Samsung, Honor, or any third-party trademark owners. All trademarks and copyrights belong to their respective owners. Nothing in this repository is sold, paywalled, or intended to infringe upon any intellectual property rights or compete commercially with upstream products (any optional coffee tip is strictly voluntary personal appreciation and grants no software license or commercial product). If you are a copyright or trademark holder and believe that any content in this repository raises a legitimate legal or intellectual property concern, please open an Issue in this repository so the maintainer can review and promptly remove or address the material in good faith.
