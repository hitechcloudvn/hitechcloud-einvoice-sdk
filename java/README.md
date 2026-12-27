# HiTechCloud eInvoice Connect — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-einvoice:0.2.0` (Java 17+).

```java
EinvoiceClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_EINVOICE_KEY"))
    .apiSecret(System.getenv("HITECHCLOUD_EINVOICE_SECRET"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
