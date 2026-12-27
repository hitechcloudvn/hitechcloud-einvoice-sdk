> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud eInvoice Connect

[![CI](https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Tạo và phát hành hoá đơn điện tử từ phần mềm của bạn dưới tài khoản nhà cung cấp hoá đơn (MISA meInvoice) của CHÍNH bạn. HiTechCloud chỉ cung cấp phần mềm kết nối, không phát hành hoá đơn hộ; không có sandbox — mỗi lần phát hành là hoá đơn thật.

Bộ SDK chính thức cho **HiTechCloud eInvoice Connect** bằng 8 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust. Gồm 6 endpoint trong 2 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://einvoice-connect-api.hitechcloud.vn/api/v1` |
| Xác thực | Chữ ký HMAC-SHA256 trên từng yêu cầu (`X-Api-Key`, `X-Api-Timestamp`, `X-Api-Nonce`, `X-Api-Signature`) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://einvoice-connect.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/tai-lieu/giai-phap-hitechcloud-pay-einvoice> |
| Sản phẩm | [/giai-phap-hitechcloud-pay-einvoice](https://hitechcloud.vn/giai-phap-hitechcloud-pay-einvoice) |
| Package Laravel | [hitechcloudvn/hitechcloud-einvoice-laravel](https://github.com/hitechcloudvn/hitechcloud-einvoice-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_EINVOICE_URL` | URL gốc (mặc định `https://einvoice-connect-api.hitechcloud.vn/api/v1`) |
| `HITECHCLOUD_EINVOICE_KEY` | Khoá API (eic_<16 hex> (key id) + 64-hex secret (shown once)) |
| `HITECHCLOUD_EINVOICE_SECRET` | Secret dùng để ký yêu cầu (không bao giờ gửi đi) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

**Ký yêu cầu.** Mỗi lần gửi (kể cả thử lại) dùng timestamp mới và nonce ngẫu nhiên 32 ký tự hex; chữ ký là HMAC-SHA256 dạng hex chữ thường, khoá bằng secret, trên chuỗi `METHOD\nTARGET\nTIMESTAMP\nNONCE\nBODY_SHA256`; TARGET là đường dẫn gồm cả `/api/v1` cộng `?query` nếu có, BODY_SHA256 là SHA-256 hex của đúng các byte thân yêu cầu. Máy chủ cho lệch giờ ±5 phút và từ chối nonce dùng lại.

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/releases); việc đăng lên npm, PyPI, Packagist, Maven Central, NuGet, RubyGems, crates.io đã chuẩn bị sẵn và sẽ bật khi có token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/releases/download/v0.1.0/hitechcloud-einvoice-0.1.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-einvoice @ git+https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk@v0.1.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-einvoice-sdk/go@v0.1.0` |
| PHP 8.1+ | thêm `{"type": "vcs", "url": "https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk"}` vào `repositories`, rồi `composer require hitechcloud/einvoice-sdk:^0.1` |
| Java 17+ | tải `hitechcloud-einvoice-0.1.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-einvoice:0.1.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Einvoice.0.1.0.nupkg` trong release (`dotnet add package HiTechCloud.Einvoice` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-einvoice", git: "https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk", tag: "v0.1.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `hitechcloud-einvoice = { git = "https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk", tag = "v0.1.0" }` |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `account` | GET | `/ping` | Kiểm tra khoá; trả trạng thái dịch vụ, hạn mức tháng và đã dùng. |
| `invoices` | POST | `/invoices` | Tạo hoá đơn nháp. Idempotent theo ref_id: gửi lại cùng ref_id trả hoá đơn cũ kèm idempotent:true. |
| `invoices` | GET | `/invoices/{ref_id}` | Chi tiết hoá đơn kèm dữ liệu đầu vào và tổng tiền đã tính. |
| `invoices` | POST | `/invoices/{ref_id}/publish` | Phát hành hoá đơn dưới tài khoản nhà cung cấp của bạn (hoá đơn thật, có giá trị pháp lý). **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `invoices` | POST | `/invoices/{ref_id}/status` | Cập nhật trạng thái cơ quan thuế từ nhà cung cấp (tax_state pending\|accepted\|rejected). |
| `invoices` | GET | `/invoices/{ref_id}/file` | Tải hoá đơn đã phát hành dạng PDF hoặc XML (JSON có content_base64). |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Giới hạn

60 yêu cầu/phút mỗi khoá, 120/phút mỗi IP nguồn; biên 5 yêu cầu/giây/IP (burst 20). Mặc định 300 hoá đơn phát hành/tháng, ≤200 dòng mỗi hoá đơn, ≤500 bản nháp. Thân ≤ 512.000 byte.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
