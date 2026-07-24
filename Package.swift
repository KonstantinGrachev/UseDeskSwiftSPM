// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "UseDeskSwiftSPM",
    defaultLocalization: "ru",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "UseDesk_SDK_Swift",
            targets: ["UseDesk_SDK_Swift"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/KonstantinGrachev/TextureSPM.git",
            exact: Version(3, 3, 1)
        ),
        .package(url: "https://github.com/Alamofire/Alamofire.git", from: "5.10.2"),
        .package(url: "https://github.com/socketio/socket.io-client-swift.git", from: "16.1.0"),
        .package(url: "https://github.com/bmoliveira/MarkdownKit.git", from: "1.7.3"),
        .package(url: "https://github.com/ashleymills/Reachability.swift.git", from: "5.2.4"),
        .package(url: "https://github.com/scinfu/SwiftSoup.git", from: "2.7.6")
    ],
    targets: [
        .target(
            name: "UseDesk_SDK_Swift",
            dependencies: [
                .product(name: "AsyncDisplayKit", package: "TextureSPM"),
                .product(name: "TextureBootstrap", package: "TextureSPM"),
                .product(name: "Alamofire", package: "Alamofire"),
                .product(name: "SocketIO", package: "socket.io-client-swift"),
                .product(name: "MarkdownKit", package: "MarkdownKit"),
                .product(name: "Reachability", package: "Reachability.swift"),
                .product(name: "SwiftSoup", package: "SwiftSoup")
            ],
            path: "Sources/UseDesk_SDK_Swift",
            resources: [
                .process("Resources")
            ],
            swiftSettings: [
                .swiftLanguageMode(.v5)
            ]
        )
    ]
)
