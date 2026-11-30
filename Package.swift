// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "AppeliumTests",
    platforms: [
        .iOS("16.0")
    ],
    products: [
        .library(name: "AppeliumTestsKit", targets: ["AppeliumTestsKit"])
    ],
    targets: [
        .binaryTarget(
            name: "AppeliumTestsKit",
            url: "https://api.appelium.com/files/public/sdks/AppeliumTestsKit/6.1.0.zip",
            checksum: "a4f390f6ce297935079403715b52f152c9661d4f1b1ba06470c5fe44fd6b14e6"
        )
    ]
)
