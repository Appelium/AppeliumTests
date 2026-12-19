// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "AppeliumTests",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "AppeliumTestsKit", targets: ["AppeliumTestsKit"])
    ],
    targets: [
        .binaryTarget(
            name: "AppeliumTestsKit",
            url: "https://api.appelium.com/files/public/sdks/AppeliumTestsKit/6.1.4.zip",
            checksum: "ae4dc53ca66a4a48aa277a4cbc5e5f98d8fad41dbacf5b3eae3f4033ff2f57d9"
        )
    ]
)
