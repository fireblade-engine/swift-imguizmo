// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Apple", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.901/CImGuizmo_Apple.artifactbundle.zip", checksum: "384b5c91bb8cbd3398bc0fc95337b429e9352bed489994097a28ab26d7635afe"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Linux", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.901/CImGuizmo_Linux.artifactbundle.zip", checksum: "2cee88e654fb7ee0f4d22a4be94e3fbb0d4670f6831ea9b5d06ad55e22997807"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Windows", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.901/CImGuizmo_Windows.artifactbundle.zip", checksum: "ba4071200ff9828a6f4ae0ed20db53d3709e15b79630f91010ea36a1d7e43dd9"),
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
        .package(url: "https://github.com/fireblade-engine/swift-imgui.git", exact: "1.92.900")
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
