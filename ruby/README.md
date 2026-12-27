# hitechcloud-einvoice (Ruby)

Official Ruby SDK for HiTechCloud eInvoice Connect. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-einvoice", git: "https://github.com/hitechcloudvn/hitechcloud-einvoice-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/einvoice"

client = HiTechCloudEinvoice::Client.new # reads HITECHCLOUD_EINVOICE_URL, HITECHCLOUD_EINVOICE_KEY, HITECHCLOUD_EINVOICE_SECRET
```

Errors inherit from `HiTechCloudEinvoice::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
