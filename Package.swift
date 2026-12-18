// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "STContacts",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "STContacts",
            targets: ["STContacts"]
        ),
    ],
    dependencies: [
        .package(name: "STBaseProject", path: "../STBaseProject")
    ],
    targets: [
        .target(
            name: "STContacts",
            dependencies: [
                .product(name: "STBaseProject", package: "STBaseProject")
            ],
            path: "Sources",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        .testTarget(
            name: "STContactsTests",
            dependencies: [
                "STContacts",
                .product(name: "STBaseProject", package: "STBaseProject")
            ],
            path: "Tests/STContactsTests"
        ),
    ],
    swiftLanguageVersions: [.v5]
)
