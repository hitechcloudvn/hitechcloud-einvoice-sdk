<p align="center"><img src="images/banner-en.png" alt="HiTechCloud eInvoice Connect SDK"></p>

# HiTechCloud eInvoice Connect SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Create and publish e-invoices from your software under your own MISA meInvoice account.

Download: [PowerPoint](hitechcloud-einvoice-sdk-en.pptx) · [PDF](hitechcloud-einvoice-sdk-en.pdf)

## Invoices without retyping

| Before | With this project |
| --- | --- |
| Staff copy orders into the invoice portal by hand | Your software creates the draft with the order data |
| A timeout leaves you unsure if the draft exists | Sending the same ref_id again returns the draft already created |
| The mobile team and the server team read the API differently | Kotlin, Swift and Dart clients follow the same rules as the server ones |
| Error handling means comparing status codes by hand | Errors arrive as types: authentication, not found, rate limit and more |

## Six calls cover the invoice life

<img src="images/features-en.png" alt="Draft first; Publish on purpose; Status refresh; PDF and XML; 11 generated clients; Requests are signed for you">

## From order to published invoice

<img src="images/flow-en.png" alt="Ping → Create the draft → Publish → Store the file">

## One manifest, eleven clients

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 6 endpoints |
| Endpoint groups: 2 | account, invoices |
| hitechcloud-einvoice-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## From install to first request

1. Create an API key at einvoice-connect.hitechcloud.vn
2. Install the package for your language, see the Install table
3. Set the environment variables shown below
4. Run the example in the examples folder of your language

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

## Limits and duties

- **No sandbox.** Every publish call issues a real invoice with legal effect: test with drafts only
- **IP allow-list is mandatory.** Requests from an address that is not listed are refused; default plan is 300 invoices per month
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-einvoice-sdk-en.pdf)
