// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TreeSitterLuau",
    products: [
        .library(name: "TreeSitterLuau", targets: ["TreeSitterLuau"]),
    ],
    dependencies: [
        .package(url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.8.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterLuau",
            dependencies: [],
            path: ".",
            sources: [
                "src/parser.c",
                "src/scanner.c",
            ],
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterLuauTests",
            dependencies: [
                .product(name: "SwiftTreeSitter", package: "swift-tree-sitter"),
                "TreeSitterLuau",
            ],
            path: "bindings/swift/TreeSitterLuauTests"
        )
    ],
    cLanguageStandard: .c11
)
