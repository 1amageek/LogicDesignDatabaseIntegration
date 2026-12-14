// swift-tools-version: 6.4
import PackageDescription

func releasedDependency(named name: String, exactVersion: Version) -> Package.Dependency {
    .package(
        url: "https://github.com/1amageek/\(name).git",
        exact: exactVersion
    )
}

let package = Package(
    name: "LogicDesignDatabaseIntegration",
    platforms: [.macOS("27.0")],
    products: [
        .library(
            name: "LogicDesignDatabaseSchema",
            targets: ["LogicDesignDatabaseSchema"]
        ),
        .library(
            name: "LogicDesignDatabaseRuntimeAdapter",
            targets: ["LogicDesignDatabaseRuntimeAdapter"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/1amageek/LogicEngine.git", revision: "1da6db83737c7147a4a16185d2feda5758de1026"),
        .package(url: "https://github.com/1amageek/CircuiteFoundation.git", exact: "26.1021.1"),
        .package(url: "https://github.com/1amageek/DesignDatabase.git", revision: "de202c729d1a1eb2d3aa6a3e2bbe1a12913eb058"),
        .package(url: "https://github.com/1amageek/LogicDesign.git", revision: "9fbffcb1dfbf37517dfc05aa0f37f53c6a5e7659"),
        .package(
            url: "https://github.com/1amageek/database-kit.git",
            exact: "26.0809.4"
        ),
        .package(
            url: "https://github.com/1amageek/database-types.git",
            exact: "26.0730.0"
        ),
        // Keep the framework namespace API available without importing StorageKit.
        .package(url: "https://github.com/1amageek/storage-kit.git", exact: "26.0807.0"),
        .package(
            url: "https://github.com/1amageek/database-framework.git",
            exact: "26.0809.1",
            traits: ["SQLite"]
        ),
    ],
    targets: [
        .target(
            name: "LogicDesignDatabaseSchema",
            dependencies: [
                .product(name: "CircuiteFoundation", package: "CircuiteFoundation"),
                .product(name: "CircuiteFoundationCrypto", package: "CircuiteFoundation"),
                .product(name: "DesignDatabaseCore", package: "DesignDatabase"),
                .product(name: "LogicIR", package: "LogicDesign"),
                .product(name: "LogicDesignSerialization", package: "LogicDesign"),
                .product(name: "LogicEngineCore", package: "LogicEngine"),
                .product(name: "PowerIntent", package: "LogicDesign"),
                .product(name: "DatabaseKit", package: "database-kit"),
                .product(name: "DatabaseTypes", package: "database-types"),
                .product(name: "DatabaseTypesFoundation", package: "database-types"),
            ], exclude: ["DESIGN.md", "ActualCellArtifacts/DESIGN.md"]
        ),
        .target(
            name: "LogicDesignDatabaseRuntimeAdapter",
            dependencies: [
                "LogicDesignDatabaseSchema",
                .product(name: "LogicEngineRuntime", package: "LogicEngine"),
                .product(name: "CircuiteFoundation", package: "CircuiteFoundation"),
                .product(name: "CircuiteFoundationCrypto", package: "CircuiteFoundation"),
                .product(name: "DesignDatabaseCore", package: "DesignDatabase"),
                .product(name: "DesignDatabaseRuntime", package: "DesignDatabase"),
                .product(name: "LogicIR", package: "LogicDesign"),
                .product(name: "LogicDesignSerialization", package: "LogicDesign"),
                .product(name: "LogicEngineCore", package: "LogicEngine"),
                .product(name: "PowerIntent", package: "LogicDesign"),
                .product(name: "Database", package: "database-framework"),
            ], exclude: ["DESIGN.md", "ActualCellArtifacts/DESIGN.md"]
        ),
        .testTarget(
            name: "LogicDesignDatabaseIntegrationTests",
            dependencies: [
                "LogicDesignDatabaseSchema",
                "LogicDesignDatabaseRuntimeAdapter",
                .product(name: "LogicEngineRuntime", package: "LogicEngine"),
                .product(name: "CircuiteFoundation", package: "CircuiteFoundation"),
                .product(name: "CircuiteFoundationCrypto", package: "CircuiteFoundation"),
                .product(name: "DesignDatabaseCore", package: "DesignDatabase"),
                .product(name: "DesignDatabaseRuntime", package: "DesignDatabase"),
                .product(name: "LogicIR", package: "LogicDesign"),
                .product(name: "LogicDesignSerialization", package: "LogicDesign"),
                .product(name: "LogicEngineCore", package: "LogicEngine"),
                .product(name: "PowerIntent", package: "LogicDesign"),
                .product(name: "Database", package: "database-framework"),
            ]
        ),
    ]
)
