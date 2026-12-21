// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "com.outsystems.plugins.barcode",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "com.outsystems.plugins.barcode",
            targets: ["OSBarcodePlugin"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/apache/cordova-ios.git", branch: "master"),
        .package(url: "https://github.com/OutSystems/OSBarcodeLib-iOS.git", exact: "3.1.0")
    ],
    targets: [
        .target(
            name: "OSBarcodePlugin",
            dependencies: [
                .product(name: "Cordova", package: "cordova-ios"),
                .product(name: "OSBarcodeLib", package: "OSBarcodeLib-iOS")
            ],
            path: "src/ios",
            // SPM uses OSBarcodeLib 3.1.0, which has vibrateOnScan. The CocoaPods pod in plugin.xml
            // is pinned to 3.0.1 (3.1.0 is not on the read-only trunk) and does not set this flag.
            swiftSettings: [.define("OSBARCODELIB_VIBRATE_ON_SCAN")]
        )
    ]
)
