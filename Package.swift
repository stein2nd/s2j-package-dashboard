// swift-tools-version: 6.3
import PackageDescription

let package = Package(
    name: "s2j-package-dashboard",
    defaultLocalization: "en",
    platforms: [
        .iOS("18.0"),
    ],
    products: [
        .library(name: "PackageDashboardCore", targets: ["PackageDashboardCore"]),
        .library(name: "PackageDashboardService", targets: ["PackageDashboardService"]),
        .library(name: "PackageDashboardUIComponents", targets: ["PackageDashboardUIComponents"]),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-docc-plugin", from: "1.0.0"),
        .package(url: "https://github.com/stein2nd/s2j-about-window.git", branch: "main"),
    ],
    targets: [
        .target(
            name: "PackageDashboardCore",
            path: "Sources/PackageDashboardCore",
        ),
        .target(
            name: "PackageDashboardService",
            dependencies: ["PackageDashboardCore"],
            path: "Sources/PackageDashboardService",
        ),
        .target(
            name: "PackageDashboardUIComponents",
            dependencies: [
                "PackageDashboardService",
                .product(name: "S2JAboutWindow", package: "s2j-about-window"),
            ],
            path: "Sources/PackageDashboardUIComponents",
            resources: [.process("Resources")],
        ),
        .testTarget(
            name: "PackageDashboardCoreTests",
            dependencies: ["PackageDashboardCore"],
            path: "Tests/PackageDashboardCoreTests",
        ),
        .testTarget(
            name: "PackageDashboardServiceTests",
            dependencies: ["PackageDashboardService", "PackageDashboardCore"],
            path: "Tests/PackageDashboardServiceTests",
        ),
        .testTarget(
            name: "PackageDashboardUIComponentsTests",
            dependencies: [
                "PackageDashboardUIComponents",
                "PackageDashboardService",
                "PackageDashboardCore",
            ],
            path: "Tests/PackageDashboardUIComponentsTests",
        ),
    ],
)
