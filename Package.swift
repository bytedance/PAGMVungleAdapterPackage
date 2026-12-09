// swift-tools-version: 5.4
import PackageDescription

let package = Package(
    name: "PAGMVungleAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "PAGMVungleAdapter", targets: ["PAGMVungleAdapterStandard"]),
        .library(name: "PAGMVungleAdapterCustom", targets: ["PAGMVungleAdapter"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Vungle/VungleAdsSDK-SwiftPackageManager.git", .exact("7.8.0")),
    ],
    targets: [
        .binaryTarget(name: "PAGMVungleAdapter", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/PAGMVungleAdapter/7.8.0.0/revisions/a8c33330262f2f3664f7c9fbd39743ad085b412580a3fdaaa6f2fba541fea573/normalized/7448302b94792a7d15379d919122598ce2289b7b18ad4ddd12ef2f1097043744/PAGMVungleAdapter.xcframework.zip", checksum: "a8c33330262f2f3664f7c9fbd39743ad085b412580a3fdaaa6f2fba541fea573"),
        .target(
            name: "PAGMVungleAdapterStandard",
            dependencies: [
                .target(name: "PAGMVungleAdapter"),
                .product(name: "VungleAdsSDK", package: "vungleadssdk-swiftpackagemanager"),
            ]),
    ]
)
