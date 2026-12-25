// swift-tools-version:5.5

import PackageDescription

let package = Package(
    name: "ScreenType",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "ScreenType", targets: ["ScreenType"])
    ],
    targets: [
        .target(name: "ScreenType", path: "ScreenType/Classes"),
        .testTarget(name: "ScreenTypeTests", dependencies: ["ScreenType"])
    ]
)
