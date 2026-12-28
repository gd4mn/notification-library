// swift-tools-version: 6.2
// The Swift version of the Notification Library, for SwiftUI apps on the Mac.
import PackageDescription

let package = Package(
    name: "NotificationLibrary",
    platforms: [.macOS(.v26)],
    products: [
        .library(name: "NotificationLibrary", targets: ["NotificationLibrary"]),
    ],
    targets: [
        .target(name: "NotificationLibrary"),
        .testTarget(name: "NotificationLibraryTests", dependencies: ["NotificationLibrary"]),
    ]
)
