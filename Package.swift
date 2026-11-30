// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "ThemeManager",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(name: "ThemeManager", targets: ["ThemeManager"]),
    ],
    targets: [
        .target(name: "ThemeManager", path: "ThemeManager/Sources"),
        .testTarget(
            name: "ThemeManagerTests",
            dependencies: ["ThemeManager"],
            path: "ThemeManager/Tests"
        )
    ]
)
