<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud eInvoice Connect: Tạo và phát hành hoá đơn điện tử từ phần mềm của bạn bằng chính tài khoản MISA meInvoice"></p>

# SDK HiTechCloud eInvoice Connect

[English](README.md) · **Tiếng Việt**

Bộ thư viện gọi HiTechCloud eInvoice Connect, phần mềm nối hệ thống của bạn với tài khoản hoá đơn điện tử bạn đã có (MISA meInvoice). Dành cho lập trình viên phần mềm bán hàng, tính phí hoặc ERP. Bạn cần khoá API, secret ký và ít nhất một IP được phép. HiTechCloud không phát hành hoá đơn hộ bạn.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-einvoice-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-einvoice-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Sáu lời gọi cho cả vòng đời hoá đơn: Tạo nháp trước; Phát hành có chủ đích; Làm mới trạng thái; Tệp PDF và XML; 11 client sinh tự động; Tự ký yêu cầu"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Ping → Tạo nháp → Phát hành → Lưu tệp"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://einvoice-connect-api.hitechcloud.vn/api/v1` |
| Xác thực | Chữ ký HMAC-SHA256 trên từng yêu cầu (`X-Api-Key`, `X-Api-Timestamp`, `X-Api-Nonce`, `X-Api-Signature`) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://einvoice-connect.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/tai-lieu/giai-phap-hitechcloud-pay-einvoice> |
| Sản phẩm | [/giai-phap-hitechcloud-pay-einvoice](https://hitechcloud.vn/giai-phap-hitechcloud-pay-einvoice) |
| Package Laravel | [hitechcloudvn/hitechcloud-einvoice-laravel](https://github.com/hitechcloudvn/hitechcloud-einvoice-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/releases/download/v0.2.0/hitechcloud-einvoice-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-einvoice @ git+https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-einvoice-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/einvoice-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/einvoice-sdk)) |
| Java 17+ | tải `hitechcloud-einvoice-0.2.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-einvoice:0.2.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Einvoice.0.2.0.nupkg` trong release (`dotnet add package HiTechCloud.Einvoice` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-einvoice", git: "https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-einvoice` ([crates.io](https://crates.io/crates/hitechcloud-einvoice)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-einvoice-kotlin:0.2.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk.git", from: "0.2.0")`, product `HiTechCloudEinvoice` |
| Dart 3.3+ / Flutter | `hitechcloud_einvoice: {git: {url: https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_einvoice` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { Einvoice } from "hitechcloud-einvoice";

const client = new Einvoice({ apiKey: process.env.HITECHCLOUD_EINVOICE_KEY, apiSecret: process.env.HITECHCLOUD_EINVOICE_SECRET });
const result = await client.account.ping();
```

**Python**

```python
from hitechcloud_einvoice import Einvoice

client = Einvoice()  # đọc HITECHCLOUD_EINVOICE_* từ biến môi trường
result = client.account.ping()
```

**Go**

```go
client, err := einvoice.NewClient(einvoice.Options{}) // đọc HITECHCLOUD_EINVOICE_*
result, err := client.Account.Ping(ctx)
```

**Kotlin**

```kotlin
val client = Einvoice() // đọc HITECHCLOUD_EINVOICE_*
val result = client.account.ping() // suspend
```

**Swift**

```swift
let client = try Einvoice() // đọc HITECHCLOUD_EINVOICE_*
let result = try await client.account.ping()
```

**Dart / Flutter**

```dart
final client = Einvoice(); // đọc HITECHCLOUD_EINVOICE_*
final result = await client.account.ping();
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_EINVOICE_URL` | URL gốc (mặc định `https://einvoice-connect-api.hitechcloud.vn/api/v1`) |
| `HITECHCLOUD_EINVOICE_KEY` | Khoá API: mã khoá `eic_…`; secret 64 ký tự hex chỉ hiện một lần |
| `HITECHCLOUD_EINVOICE_SECRET` | Secret dùng để ký yêu cầu (không bao giờ gửi đi) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

**Ký yêu cầu.** Mỗi lần gửi (kể cả thử lại) dùng timestamp mới và nonce ngẫu nhiên 32 ký tự hex; chữ ký là HMAC-SHA256 dạng hex chữ thường, khoá bằng secret, trên chuỗi `METHOD\nTARGET\nTIMESTAMP\nNONCE\nBODY_SHA256`; TARGET là đường dẫn gồm cả `/api/v1` cộng `?query` nếu có, BODY_SHA256 là SHA-256 hex của đúng các byte thân yêu cầu. Máy chủ cho lệch giờ ±5 phút và từ chối nonce dùng lại.

> Mỗi khoá bắt buộc có danh sách IP: 1 đến 10 dải CIDR công khai, không rộng hơn /24 với IPv4 hoặc /64 với IPv6, kiểm tra sau chữ ký (`403 ip_not_allowed`). Mỗi tài khoản tối đa 5 khoá. Sai khoá, timestamp, nonce hoặc chữ ký đều trả `401 unauthorized`; nonce dùng lại trả `401 replayed_nonce`.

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

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"ok":false,"error":"<code>"}`.

## Giới hạn

60 yêu cầu/phút mỗi khoá, 120/phút mỗi IP nguồn; biên 5 yêu cầu/giây/IP (burst 20). Mặc định 300 hoá đơn phát hành/tháng, ≤200 dòng mỗi hoá đơn, ≤500 bản nháp. Thân ≤ 512.000 byte.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
