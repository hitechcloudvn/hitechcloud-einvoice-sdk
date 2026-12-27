// Example: credentials come from HITECHCLOUD_EINVOICE_KEY / HITECHCLOUD_EINVOICE_SECRET.
// Run: swift run HiTechCloudEinvoiceExample
import Foundation
import HiTechCloudEinvoice

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Einvoice()
            let result = try await client.account.ping()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
