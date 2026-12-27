# HiTechCloud eInvoice Connect — .NET SDK

NuGet package: `HiTechCloud.Einvoice` (.NET 8).

```csharp
using HiTechCloud.Einvoice;

var client = new EinvoiceClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_EINVOICE_KEY"), ApiSecret = Environment.GetEnvironmentVariable("HITECHCLOUD_EINVOICE_SECRET") });
```

Build and test: `dotnet test tests/HiTechCloud.Einvoice.Tests`. See the repository [README](../README.md) for the full guide.
