// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "StatiumSwift",
  platforms: [.iOS(.v15), .macOS(.v15)],
  products: [
    .library(
      name: "StatiumSwift",
      targets: ["StatiumSwift"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/eu-digital-identity-wallet/SwiftCBOR.git", from: "0.7.0"),
    .package(url: "https://github.com/apple/swift-collections.git", from: "1.7.5"),
  ],
  targets: [
    .target(
      name: "StatiumSwift",
      dependencies: ["SwiftCBOR", .product(name: "Collections", package: "swift-collections")]
    ),
    .testTarget(
      name: "StatiumSwiftTests",
      dependencies: ["StatiumSwift", "SwiftCBOR", .product(name: "Collections", package: "swift-collections")]
    )
  ]
)
