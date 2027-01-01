// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Apple", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.905/CImGuizmo_Apple.artifactbundle.zip", checksum: "ae8d7a308c4afe6337547ba5900ddc42ccc6218ca21ed1214c302c5f0d41a814"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Linux", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.905/CImGuizmo_Linux.artifactbundle.zip", checksum: "fd455466c8bdd4e0c3de677b7cdb78622944459e260bb832db356d8610321ccc"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Windows", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.905/CImGuizmo_Windows.artifactbundle.zip", checksum: "8b14c8f9aa422a58a58b07055bd2307c121c9327d445c19a1dcdd4eb14df9f6a"),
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
    platforms: platforms.isEmpty ? nil : platforms, // SwiftPM rejects an empty list
    products: [.library(name: "ImGuizmo", targets: ["ImGuizmo"])],
    dependencies: [
        .package(url: "https://github.com/fireblade-engine/swift-imgui.git", exact: "1.92.905")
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
