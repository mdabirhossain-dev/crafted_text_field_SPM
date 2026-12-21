// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "CraftedTextField",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v18),             // Also covers iPadOS
        .macCatalyst(.v18),
        .macOS(.v15),
        .tvOS(.v18),
        .watchOS(.v11),
        .visionOS(.v2)
    ],
    products: [
        .library(name: "CraftedTextField", targets: ["CraftedTextField"])
    ],
    targets: [
        .target(name: "CraftedTextField", resources: [.process("Resources")]),
        .testTarget(name: "CraftedTextFieldTests", dependencies: ["CraftedTextField"], resources: [.process("Fixtures")])
    ],
    swiftLanguageModes: [.v6]
)
