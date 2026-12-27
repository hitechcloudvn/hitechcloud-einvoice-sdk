> **English** | [Tiếng Việt](README.vi.md)

# HiTechCloud eInvoice Connect SDK

[![CI](https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Create and publish e-invoices from your own software under YOUR OWN e-invoice provider (MISA meInvoice) account. HiTechCloud only provides the connection software and never issues invoices on your behalf; there is no sandbox — every publish is a real invoice.

Official SDKs for **HiTechCloud eInvoice Connect** in 11 languages: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. 6 endpoints in 2 groups, all generated from one manifest so every language behaves the same.

| | |
|---|---|
| API base URL | `https://einvoice-connect-api.hitechcloud.vn/api/v1` |
| Authentication | HMAC-SHA256 request signature (`X-Api-Key`, `X-Api-Timestamp`, `X-Api-Nonce`, `X-Api-Signature`) |
| Portal (keys, settings) | <https://einvoice-connect.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/tai-lieu/giai-phap-hitechcloud-pay-einvoice> |
| Products | [/giai-phap-hitechcloud-pay-einvoice](https://hitechcloud.vn/giai-phap-hitechcloud-pay-einvoice) |
| Laravel package | [hitechcloudvn/hitechcloud-einvoice-laravel](https://github.com/hitechcloudvn/hitechcloud-einvoice-laravel) |

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_EINVOICE_URL` | Base URL (default `https://einvoice-connect-api.hitechcloud.vn/api/v1`) |
| `HITECHCLOUD_EINVOICE_KEY` | API key (eic_<16 hex> (key id) + 64-hex secret (shown once)) |
| `HITECHCLOUD_EINVOICE_SECRET` | API secret used to sign requests (never sent over the wire) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

**Request signing.** Each attempt sends a fresh timestamp and a random 32-character hex nonce; the signature is lower-case hex HMAC-SHA256, keyed with your secret, of `METHOD\nTARGET\nTIMESTAMP\nNONCE\nBODY_SHA256`, where TARGET is the request path including `/api/v1` plus `?query` when present and BODY_SHA256 is the hex SHA-256 of the exact body bytes. The server allows ±5 minutes of clock skew and rejects reused nonces.

> Mandatory IP allow-list per key (1–10 public CIDR, no wider than /24 IPv4 or /64 IPv6), checked after the signature → 403 ip_not_allowed. Up to 5 keys. All key/timestamp/nonce/signature failures → 401 unauthorized; reused nonce → 401 replayed_nonce.

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk/releases/download/v0.2.0/hitechcloud-einvoice-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-einvoice @ git+https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-einvoice-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/einvoice-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/einvoice-sdk)) |
| Java 17+ | download `hitechcloud-einvoice-0.2.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-einvoice:0.2.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Einvoice.0.2.0.nupkg` from the release (`dotnet add package HiTechCloud.Einvoice` once published) |
| Ruby 3.1+ | `gem "hitechcloud-einvoice", git: "https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-einvoice` ([crates.io](https://crates.io/crates/hitechcloud-einvoice)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-einvoice-kotlin:0.2.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk.git", from: "0.2.0")`, product `HiTechCloudEinvoice` |
| Dart 3.3+ / Flutter | `hitechcloud_einvoice: {git: {url: https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_einvoice` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Einvoice } from "hitechcloud-einvoice";

const client = new Einvoice({ apiKey: process.env.HITECHCLOUD_EINVOICE_KEY, apiSecret: process.env.HITECHCLOUD_EINVOICE_SECRET });
const result = await client.account.ping();
```

**Python**

```python
from hitechcloud_einvoice import Einvoice

client = Einvoice()  # reads HITECHCLOUD_EINVOICE_* from the environment
result = client.account.ping()
```

**Go**

```go
client, err := einvoice.NewClient(einvoice.Options{}) // reads HITECHCLOUD_EINVOICE_*
result, err := client.Account.Ping(ctx)
```

**Kotlin**

```kotlin
val client = Einvoice() // reads HITECHCLOUD_EINVOICE_*
val result = client.account.ping() // suspend
```

**Swift**

```swift
let client = try Einvoice() // reads HITECHCLOUD_EINVOICE_*
let result = try await client.account.ping()
```

**Dart / Flutter**

```dart
final client = Einvoice(); // reads HITECHCLOUD_EINVOICE_*
final result = await client.account.ping();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `account` | GET | `/ping` | Check the key; returns service status, monthly quota and usage. |
| `invoices` | POST | `/invoices` | Create a draft invoice. Idempotent on ref_id: same ref_id returns the existing invoice with idempotent:true. |
| `invoices` | GET | `/invoices/{ref_id}` | Invoice details with your input and computed totals. |
| `invoices` | POST | `/invoices/{ref_id}/publish` | Publish the invoice under your own provider account (real, legally binding). **(real, billable or irreversible)** |
| `invoices` | POST | `/invoices/{ref_id}/status` | Refresh the tax-authority status from the provider (tax_state pending\|accepted\|rejected). |
| `invoices` | GET | `/invoices/{ref_id}/file` | Download the published invoice as PDF or XML (JSON with content_base64). |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"ok":false,"error":"<code>"}`.
## Limits

60 requests/min per key, 120/min per source IP; edge 5 req/s per IP (burst 20). Default 300 published invoices/month, ≤200 lines per invoice, ≤500 open drafts. Body ≤ 512,000 bytes.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)
