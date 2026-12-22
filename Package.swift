// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "JDRenamableTableView",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "JDRenamableTableView", targets: ["JDRenamableTableView"]),
        .library(name: "TPKeyboardAvoiding", targets: ["TPKeyboardAvoiding"])
    ],
    dependencies: [
        .package(url: "https://github.com/johannesd/JDBindings.git", from: "0.1.2")
    ],
    targets: [
        .target(
            name: "JDRenamableTableView",
            dependencies: [
                .product(name: "JDBindings", package: "JDBindings"),
                "TPKeyboardAvoiding"
            ],
            path: ".",
            exclude: ["JDRenamableTableView.podspec", "README.md", "TPKeyboardAvoiding"],
            publicHeadersPath: "include",
            cSettings: [.headerSearchPath("include/JDRenamableTableView")]
        ),
        .target(
            name: "TPKeyboardAvoiding",
            path: "TPKeyboardAvoiding",
            exclude: ["LICENSE.txt"],
            publicHeadersPath: "include",
            cSettings: [.headerSearchPath("include/TPKeyboardAvoiding")]
        )
    ]
)
