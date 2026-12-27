//! Example: credentials come from `HITECHCLOUD_EINVOICE_KEY` / `HITECHCLOUD_EINVOICE_SECRET`.
//! Run with `cargo run --example basic`.

use hitechcloud_einvoice::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.account().ping().await?;
    println!("{result}");
    Ok(())
}
