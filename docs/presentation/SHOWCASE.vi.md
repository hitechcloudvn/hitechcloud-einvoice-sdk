<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud eInvoice Connect"></p>

# Showcase: SDK HiTechCloud eInvoice Connect

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Tạo và phát hành hoá đơn điện tử từ phần mềm của bạn bằng chính tài khoản MISA meInvoice.

Tải về: [PowerPoint](hitechcloud-einvoice-sdk-vi.pptx) · [PDF](hitechcloud-einvoice-sdk-vi.pdf)

## Xuất hoá đơn không phải gõ lại

| Trước đây | Với dự án này |
| --- | --- |
| Nhân viên chép đơn hàng vào cổng hoá đơn bằng tay | Phần mềm của bạn tạo hoá đơn nháp từ dữ liệu đơn hàng |
| Hết thời gian chờ nên không biết hoá đơn nháp đã tạo chưa | Gửi lại cùng ref_id sẽ nhận về đúng bản nháp đã tạo |
| Nhóm di động và nhóm máy chủ hiểu API mỗi bên một kiểu | Client Kotlin, Swift, Dart theo cùng quy tắc với client phía máy chủ |
| Xử lý lỗi bằng cách so mã trạng thái từng chỗ | Lỗi có kiểu riêng: xác thực, không tìm thấy, vượt giới hạn và các loại khác |

## Sáu lời gọi cho cả vòng đời hoá đơn

<img src="images/features-vi.png" alt="Tạo nháp trước; Phát hành có chủ đích; Làm mới trạng thái; Tệp PDF và XML; 11 client sinh tự động; Tự ký yêu cầu">

## Từ đơn hàng đến hoá đơn đã phát hành

<img src="images/flow-vi.png" alt="Ping → Tạo nháp → Phát hành → Lưu tệp">

## Một manifest, mười một client

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 6 endpoint |
| Nhóm endpoint: 2 | account, invoices |
| hitechcloud-einvoice-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Từ cài đặt đến yêu cầu đầu tiên

1. Tạo khoá API tại einvoice-connect.hitechcloud.vn
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt các biến môi trường như bên dưới
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/einvoice-sdk
cargo add hitechcloud-einvoice

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-einvoice-sdk
pip install "git+https://$REPO@v0.2.0#subdirectory=python"
go get $REPO/go@v0.2.0

export HITECHCLOUD_EINVOICE_KEY=...
export HITECHCLOUD_EINVOICE_SECRET=...
```

## Giới hạn và trách nhiệm

- **Không có sandbox.** Mỗi lần phát hành là một hoá đơn thật có giá trị pháp lý: chỉ thử với bản nháp
- **Bắt buộc khai báo IP.** Yêu cầu từ IP chưa khai báo sẽ bị từ chối; gói mặc định 300 hoá đơn mỗi tháng
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-einvoice-sdk-vi.pdf)
