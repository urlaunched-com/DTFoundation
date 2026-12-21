// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DTFoundation",
    platforms: [
        .iOS("18.0"),
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "DTFoundation",
            targets: ["DTFoundation"]
        ),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "DTFoundation",
            path: ".",
            exclude: [
                "LICENSE",
                "readme.markdown",
                // Everything below is outside the Core, DTAnimatedGIF, DTHTMLParser and UIKit subspecs the app compiled through CocoaPods.
                "AppledocSettings.plist",
                "Core/DTFoundation-Info.plist",
                "Core/DTFoundation-Prefix.pch",
                "Core/DTFoundation.h",
                "Core/Source/DTASN1",
                "Core/Source/DTAWS",
                "Core/Source/DTAsyncFileDeleter",
                "Core/Source/DTReachability",
                "Core/Source/DTSQLite",
                "Core/Source/DTScripting",
                "Core/Source/DTUTI",
                "Core/Source/DTZipArchive",
                "Core/Source/Externals",
                "Core/Source/OSX",
                "Core/Source/Runtime",
                "Core/Source/iOS/BlocksAdditions",
                "Core/Source/iOS/DTProgressHUD",
                "Core/Source/iOS/DTSidePanel",
                "Core/Source/iOS/Debug",
                "Core/include",
                "DTFoundation.podspec",
                "DTFoundation.xcodeproj",
                "Demo",
                "Documentation",
                "Package.swift",
                "README.md",
                "Test",
                "build.gradle",
                "coveralls.rb",
            ],
            cSettings: [
                .headerSearchPath("include/DTFoundation"),
                .define("NS_BLOCK_ASSERTIONS", to: "1", .when(configuration: .release)),
            ],
            swiftSettings: [
                .enableUpcomingFeature("MemberImportVisibility"),
            ],
            linkerSettings: [
                .linkedFramework("ImageIO"),
                .linkedFramework("QuartzCore"),
                .linkedLibrary("xml2"),
            ]
        ),
    ]
)
