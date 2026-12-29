// swift-tools-version: 5.9
// Copyright (C) 2026 Thomas Gontard. Additional terms: see NOTICE.
// SPDX-License-Identifier: GPL-3.0-only

import PackageDescription

let package = Package(
    name: "VLSKit",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .watchOS(.v9),
    ],
    products: [
        .library(name: "VLSKit", targets: ["VLSKit"]),
        .library(name: "VLSKitUI", targets: ["VLSKitUI"]),
    ],
    targets: [
        .target(
            name: "VLSKit",
            path: "Sources/VLSKit"
        ),
        .target(
            name: "VLSKitUI",
            dependencies: ["VLSKit"],
            path: "Sources/VLSKitUI"
        ),
        .testTarget(
            name: "VLSKitTests",
            dependencies: ["VLSKit"],
            path: "Tests/VLSKitTests"
        ),
    ]
)
