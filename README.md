# Đếm Ngày Ra Quân

Ứng dụng iOS (SwiftUI) đếm ngược ngày ra quân của **Hạ sĩ Nguyễn Hoàng Đa** tới **19/01/2027**, giao diện Giáng sinh trắng - đỏ - vàng gold sang trọng.

## Tính năng

- Đếm ngược ngày / giờ / phút / giây theo thời gian thực
- Mốc mặc định: 19/01/2027 (giờ Việt Nam)
- Chỉnh lại ngày ra quân trong app, ngày được lưu tự động
- Hiệu ứng tuyết rơi, đèn Giáng sinh và các mốc 30 / 14 / 7 / 1 ngày

## Tải file IPA

Repo này có sẵn GitHub Actions để tự build IPA:

1. Vào tab **Actions** của repo trên GitHub
2. Chọn workflow **Build IPA**
3. Mở lần chạy mới nhất, tải artifact **DemNgayRaQuan-unsigned-ipa**
4. Giải nén để lấy file `DemNgayRaQuan-unsigned.ipa`

> Lưu ý: Đây là IPA **chưa ký** (unsigned) vì build trên GitHub Actions không có chứng chỉ Apple của bạn. Muốn cài lên iPhone, bạn cần ký lại bằng Apple ID của mình qua các công cụ sideload như AltStore / SideStore / Sideloadly, hoặc mở project bằng Xcode trên Mac và chạy trực tiếp lên máy của bạn.

## Build bằng Xcode

1. Mở `DemNgayRaQuan.xcodeproj` bằng Xcode trên macOS
2. Chọn target **DemNgayRaQuan**, đổi **Team** và **Bundle Identifier** nếu cần
3. Chọn iPhone của bạn rồi bấm **Run**

## Build IPA thủ công trên Mac

```bash
xcodebuild \
  -project DemNgayRaQuan.xcodeproj \
  -scheme DemNgayRaQuan \
  -configuration Release \
  -sdk iphoneos \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO

mkdir -p Payload
cp -R build/Build/Products/Release-iphoneos/DemNgayRaQuan.app Payload/
zip -r DemNgayRaQuan-unsigned.ipa Payload
```

## Giao diện và tính năng mới

- Giao diện Giáng sinh trắng - đỏ - xanh lá, lấy cảm hứng từ app UI hiện đại: header đỏ, thẻ trắng bo tròn, ô xanh lá và thanh điều hướng dưới
- Thay đổi ảnh đại diện bằng ảnh trong máy
- Bên cạnh tên, cấp bậc, đơn vị và ngày ra quân đều có chữ **edit** màu xanh gạch chân để sửa nhanh
- Animation tuyết rơi, Ông già Noel bay nhẹ, chuyển tab và số đếm ngược mượt bằng hiệu ứng spring
- Tab Lịch, tab Điều muốn làm sau ra quân, tab Hồ sơ
- Tiến độ phục vụ khi thêm ngày nhập ngũ
- Lời nhắc mỗi ngày, chia sẻ đếm ngược và nhắc thông báo mỗi sáng 7:00
