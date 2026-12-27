// Example (not a test): credentials come from HITECHCLOUD_EINVOICE_KEY / HITECHCLOUD_EINVOICE_SECRET.
package vn.hitechcloud.einvoice;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        EinvoiceClient client = EinvoiceClient.fromEnvironment();
        try {
            System.out.println(client.account().ping());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
