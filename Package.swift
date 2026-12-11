// swift-tools-version: 5.9
import PackageDescription
let package = Package(name: "SocialStudio", platforms: [.macOS(.v14)], products: [.executable(name: "SocialStudio", targets: ["SocialStudio"])], targets: [.target(name: "SocialCore"), .executableTarget(name: "SocialStudio", dependencies: ["SocialCore"]), .testTarget(name: "SocialCoreTests", dependencies: ["SocialCore"])])
