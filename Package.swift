// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Apple", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.902/CImGuizmo_Apple.artifactbundle.zip", checksum: "0b957d706c096db6532b0ef1c7b8030b523d3f9c4bcb33f370a330d89a0a33da"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Linux", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.902/CImGuizmo_Linux.artifactbundle.zip", checksum: "46fede84a67b4c05d3119ad5298642b3b6dcf234742293510aa66a4bcf2389ac"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Windows", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.902/CImGuizmo_Windows.artifactbundle.zip", checksum: "2da6911bd8654955f57bbcbad00f3beea13bedd00c3d95f0b7cb78b63c1a6749"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

// BEGIN PLATFORMS (written by the shared-actions manifest writer from its platforms.json; empty on main)
let platforms: [SupportedPlatform] = [.macOS("15.0"), .iOS("18.0"), .tvOS("26.0"), .visionOS("26.0")]
// END PLATFORMS

// ImGuizmo is C++ and draws through Dear ImGui (swift-imgui; Scripts/build.env reads this pin).
let cxxRuntime: [LinkerSetting] = [
    .linkedLibrary("c++", .when(platforms: [.macOS, .iOS, .tvOS, .visionOS])),
    .linkedLibrary("stdc++", .when(platforms: [.linux]))
]

let package = Package(
    name: "swift-imguizmo",
    platforms: platforms,
    products: [.library(name: "ImGuizmo", targets: ["ImGuizmo"])],
    dependencies: [
        .package(url: "https://github.com/fireblade-engine/swift-imgui.git", exact: "1.92.902")
    ],
    targets: binaries + [
        .target(
            name: "ImGuizmo",
            dependencies: binaries.map { .target(name: $0.name) } + [.product(name: "ImGui", package: "swift-imgui")],
            linkerSettings: cxxRuntime
        ),
        .testTarget(name: "ImGuizmoTests", dependencies: ["ImGuizmo"], linkerSettings: cxxRuntime)
    ],
    cxxLanguageStandard: .cxx20
)
