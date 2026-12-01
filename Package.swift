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
            url: "https://api.appelium.com/files/public/sdks/AppeliumTestsKit/6.1.2.zip",
            checksum: "3050e0ba1859b1fd82e1aed25e6e153e7785d3c4ceae7e2dcba88e5e489e4540"
        )
    ]
)
