// swift-tools-version:5.9
// Swift Package for the HiTechCloud eInvoice Connect SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudEinvoice",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudEinvoice", targets: ["HiTechCloudEinvoice"]),
    ],
    dependencies: [
        // CryptoKit on Apple platforms, swift-crypto (same API) on Linux
        .package(url: "https://github.com/apple/swift-crypto.git", "3.0.0"..<"5.0.0"),
    ],
    targets: [
        .target(
            name: "HiTechCloudEinvoice",
            dependencies: [.product(name: "Crypto", package: "swift-crypto", condition: .when(platforms: [.linux]))],
            path: "swift/Sources/HiTechCloudEinvoice"
        ),
        .testTarget(
            name: "HiTechCloudEinvoiceTests",
            dependencies: ["HiTechCloudEinvoice"],
            path: "swift/Tests/HiTechCloudEinvoiceTests"
        ),
        .executableTarget(
            name: "HiTechCloudEinvoiceExample",
            dependencies: ["HiTechCloudEinvoice"],
            path: "swift/Examples/Basic"
        ),
    ]
)
