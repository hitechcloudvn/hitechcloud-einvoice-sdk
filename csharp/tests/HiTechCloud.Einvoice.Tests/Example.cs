// Example (not a test): credentials come from HITECHCLOUD_EINVOICE_KEY / HITECHCLOUD_EINVOICE_SECRET.
using System;
using System.Threading.Tasks;
using HiTechCloud.Einvoice;

namespace HiTechCloud.Einvoice.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new EinvoiceClient();
            try
            {
                Console.WriteLine(await client.Account.PingAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
