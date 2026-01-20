// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SaveData",
    platforms: [.iOS(.v17)],
    products: [
        .library(
            name: "SaveData",
            targets: ["SaveData"]),
    ],
    dependencies: [
            .package(path: "../SaveDomain"),
            .package(path: "../CoreData")
        ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "SaveData",
            dependencies: [
            .product(name: "SaveDomain", package: "SaveDomain"),
            .product(name: "CoreData", package: "CoreData")
          ]
        ),
        
        .testTarget(
            name: "SaveDataTests",
            dependencies: ["SaveData"]),
    ]
)
