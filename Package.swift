// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SimpleLibrary",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "SimpleLibrary",
            targets: ["SimpleLibrary"]
        ),
        .library(
            name: "SimpleLibraryStrip",
            targets: ["SimpleLibraryStrip"]
        ),
        .executable(
            name: "Consumer",
            targets: ["Consumer"]),

            .executable(
                name: "ConsumerStrip",
                targets: ["ConsumerStrip"]),

    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "SimpleLibrary"
        ),
        .target(
            name: "SimpleLibraryStrip",
            swiftSettings: [
                .unsafeFlags([
                    "-Xfrontend", "-internalize-at-link",
                    "-Xfrontend", "-lto=llvm-full",
                    "-Xfrontend", "-disable-reflection-metadata",
                    "-Xfrontend", "-conditional-runtime-records"
                ])
            ]
        ),
        .executableTarget(
            name: "Consumer",
            dependencies: ["SimpleLibrary"]
        ),
        .executableTarget(
            name: "ConsumerStrip",
            dependencies: ["SimpleLibraryStrip"],
            swiftSettings: [
                .unsafeFlags([
                    "-Xfrontend", "-internalize-at-link",
                    "-Xfrontend", "-lto=llvm-full",
                    "-Xfrontend", "-disable-reflection-metadata",
                    "-Xfrontend", "-conditional-runtime-records"
                ])
            ],
            linkerSettings: [
                .unsafeFlags([
                    "-Xlinker", "-dead_strip",
                    "-Xlinker", "-no_exported_symbols",
                    
                    "-Xlinker", "-why_live",
		    // This one is the "OVERRIDE_ME_MAYBE" method:
		    // "-Xlinker", "_$s18SimpleLibraryStrip12SUBCLASSABLEC17OVERRIDE_ME_MAYBEyyF"
		    "-Xlinker", "l_$s18SimpleLibraryStrip12SUBCLASSABLECHn"
                    // _$s18SimpleLibraryStrip12SUBCLASSABLEC17OVERRIDE_ME_MAYBEyyFTq
                ])
            ]
        ),
    ]
)
