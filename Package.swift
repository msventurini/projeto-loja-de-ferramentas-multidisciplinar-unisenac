// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package: Package = Package(
    name: "projeto-poo-unisenac",
    products: [
        
        .plugin(
            name: "projeto-poo-unisenac",
            targets: ["projeto_poo_unisenac"]
        ),
    ],
    dependencies: [
        .package(path: "./packages/swift-protobuf"),
        .package(path: "./packages/swift-subprocess"),
    ],
    targets: [
        .executableTarget(name: "FacilityManager"),
        .plugin(
            name: "projeto_poo_unisenac",
            capability: .command(intent: .custom(
                verb: "resolve_submodules",
                description: "download or update the package dependencies"
            ))
        ),
        .target(name: "BuildUtils")
    ]
)
