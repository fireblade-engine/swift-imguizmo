// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Apple", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.900/CImGuizmo_Apple.artifactbundle.zip", checksum: "a4abbce6cf2d12202e3d527aa2cfe240ba74277f0c602fb7323f1630b47d5af0"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Linux", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.900/CImGuizmo_Linux.artifactbundle.zip", checksum: "04944fe60631f4144ff5d8c3396b48d5a0b3084c70799afb355694d81abc0255"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CImGuizmo_Windows", url: "https://github.com/fireblade-engine/swift-imguizmo/releases/download/1.92.900/CImGuizmo_Windows.artifactbundle.zip", checksum: "979f607917fe96ce31f61c3dd6b7e58f2d2b9b22c045e9cf16bcd93bd078fb22"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

// ImGuizmo is C++ and draws through Dear ImGui (swift-imgui; Scripts/build.env reads this pin).
let cxxRuntime: [LinkerSetting] = [
    .linkedLibrary("c++", .when(platforms: [.macOS, .iOS, .tvOS, .visionOS])),
    .linkedLibrary("stdc++", .when(platforms: [.linux]))
]

let package = Package(
    name: "swift-imguizmo",
    platforms: [.macOS(.v15), .iOS(.v18), .tvOS(.v26), .visionOS(.v26)],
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
