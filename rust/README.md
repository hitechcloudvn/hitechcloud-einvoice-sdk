# hitechcloud-einvoice (Rust)

Official Rust SDK for HiTechCloud eInvoice Connect. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-einvoice = { git = "https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_einvoice::{Client, Options};

# async fn run() -> Result<(), hitechcloud_einvoice::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_EINVOICE_URL, HITECHCLOUD_EINVOICE_KEY, HITECHCLOUD_EINVOICE_SECRET
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
