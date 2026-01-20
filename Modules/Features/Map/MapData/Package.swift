// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MapData",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "MapData",
            targets: ["MapData"]),
    ],
    dependencies: [
            .package(path: "../MapDomain"),
            .package(path: "../CoreData")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "MapData",
            dependencies: [
            .product(name: "MapDomain", package: "MapDomain"),
            .product(name: "CoreData", package: "CoreData")
            
          ]
        
        ),
        .testTarget(
            name: "MapDataTests",
            dependencies: ["MapData"]),
    ]
)
