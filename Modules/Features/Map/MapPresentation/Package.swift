// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MapPresentation",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "MapPresentation",
            targets: ["MapPresentation"]),
    ],
    dependencies: [
            .package(path: "../MapDomain"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "MapPresentation",
            dependencies: [
            .product(name: "MapDomain", package: "MapDomain"),
            
          ]
        ),
        .testTarget(
            name: "MapPresentationTests",
            dependencies: ["MapPresentation"]),
    ]
)
