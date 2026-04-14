// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ProgressNotifications",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "ProgressNotifications",
            targets: ["ProgressNotificationsPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", from: "8.0.0")
    ],
    targets: [
        .target(
            name: "ProgressNotificationsPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "Cordova", package: "capacitor-swift-pm")
            ],
            path: "ios/Sources/ProgressNotificationsPlugin"),
        .testTarget(
            name: "ProgressNotificationsPluginTests",
            dependencies: ["ProgressNotificationsPlugin"],
            path: "ios/Tests/ProgressNotificationsPluginTests")
    ]
)