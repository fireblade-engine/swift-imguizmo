// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Apple", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.904/CImGuizmo_Apple.artifactbundle.zip", checksum: "4202cc522149b0f6ddc45f8a9d80e0bb405ca34384df38253b24331c6f265a5f"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Linux", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.904/CImGuizmo_Linux.artifactbundle.zip", checksum: "e3def6d5acbdf75fb3c1107c1a54ead3bc399cfdebc86e3b03ef212bf3f05d66"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Windows", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.904/CImGuizmo_Windows.artifactbundle.zip", checksum: "f337900ad869bd4511bc07d82513b060e92553f6872890cc4e2f25907b13029c"),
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
        .package(url: "https://github.com/fireblade-engine/swift-imgui.git", exact: "1.92.903")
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
