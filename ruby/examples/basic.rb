# frozen_string_literal: true

# Credentials come from HITECHCLOUD_EINVOICE_KEY / HITECHCLOUD_EINVOICE_SECRET.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/einvoice"

client = HiTechCloudEinvoice::Client.new
begin
  puts client.account.ping.inspect
rescue HiTechCloudEinvoice::Error => e
  warn "#{e.class}: #{e.message}"
end
