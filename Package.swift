// swift-tools-version: 5.10

import PackageDescription

struct Dependency {
  let url: String
  let version: String
  
  init(url: String, from version: String) {
    self.url = "https://\(url)"
    self.version = version
  }
}

let dependencies: [Dependency] = [
  Dependency(url: "github.com/vapor/vapor", from: "4.0.0"),
  Dependency(url: "github.com/vapor-community/HTMLKit.git", from: "3.0.0-alpha")
]

let package = Package(
  name: "zyy",
  platforms: [.macOS(.v10_15)],
  dependencies: dependencies.map({
    .package(url: $0.url, from: .init(stringLiteral: $0.version))
  }),
  targets: [
    .executableTarget(
      name: "zyy",
      dependencies: [
        .product(name: "Vapor", package: "vapor"),
        .product(name: "HTMLKit", package: "HTMLKit"),
      ]
    ),
    .testTarget(
      name: "zyyTests",
      dependencies: [
        .target(name: "zyy"),
        .product(name: "XCTVapor", package: "vapor"),
      ]
    )
  ]
)
