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
            url: "https://api.appelium.com/files/public/sdks/AppeliumTestsKit/6.1.1.zip",
            checksum: "5158cd41b3545fa7b9362a5c8ffc280e92e50852d5652127c5359572f71ec4ad"
        )
    ]
)
