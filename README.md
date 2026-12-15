# swift-imguizmo

[![license](https://img.shields.io/badge/license-MIT-brightgreen.svg)](LICENSE)
[![release](https://img.shields.io/github/v/release/fireblade-engine/swift-imguizmo)](https://github.com/fireblade-engine/swift-imguizmo/releases/latest)
[![build](https://github.com/fireblade-engine/swift-imguizmo/actions/workflows/dependency.yml/badge.svg?branch=main)](https://github.com/fireblade-engine/swift-imguizmo/actions/workflows/dependency.yml)

[cimguizmo](https://github.com/cimgui/cimguizmo), the C binding of [ImGuizmo](https://github.com/CedricGuillemet/ImGuizmo) (a 3D gizmo and editing widget library in C++ for Dear ImGui), as a Swift package with prebuilt static libraries. Developed and maintained as part of the [Fireblade Game Engine project](https://github.com/fireblade-engine).

---

## Installation

swift-imguizmo requires Swift 6.2 or later and Swift Package Manager (SPM). It supports macOS, iOS, tvOS, and visionOS (arm64), Linux (x86_64), and Windows (x86_64). It draws through [swift-imgui](https://github.com/fireblade-engine/swift-imgui), which is pinned to an exact version and comes in automatically.

Add it to your `Package.swift`:

```swift
// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MyGame",
    platforms: [.macOS(.v15)],
    dependencies: [
        .package(url: "https://github.com/fireblade-engine/swift-imguizmo.git", from: "1.92.0")
    ],
    targets: [
        .executableTarget(
            name: "MyGame",
            dependencies: [.product(name: "ImGuizmo", package: "swift-imguizmo")])
    ]
)
```

> [!IMPORTANT]
> Depend on a release, not on `main`: the prebuilt libraries are attached to releases only.

---

## Quickstart

The `ImGuizmo` module exposes the C API of cimguizmo unchanged; there is no Swift API on top of it. Use it together with the `ImGui` module of swift-imgui, which owns the ImGui context:

```swift
import ImGuizmo

func isGizmoIdle() -> Bool {
    ImGuizmo_Enable(true)
    return !ImGuizmo_IsUsing()
}
```

The full API is documented in the [cimguizmo repository](https://github.com/cimgui/cimguizmo) and the [ImGuizmo repository](https://github.com/CedricGuillemet/ImGuizmo).

---

## Versioning

cimguizmo has no versions of its own, so the version follows Dear ImGui: MAJOR.MINOR.PATCH is the Dear ImGui version of the pinned swift-imgui release, with PATCH being the Dear ImGui patch × 100 plus the revision of this package. Each release names the exact cimguizmo commit.

---

## Contributing

This project is maintained by [Christian Treffs](https://github.com/ctreffs). Report problems with the C binding [upstream in cimguizmo](https://github.com/cimgui/cimguizmo/issues), problems with ImGuizmo itself [there](https://github.com/CedricGuillemet/ImGuizmo/issues), and problems with this package [here](https://github.com/fireblade-engine/swift-imguizmo/issues).

How to build, test, update, and release it: [dependency repo guide](https://github.com/fireblade-engine/shared-actions/blob/main/docs/dependency-repos.md).

---

## License

The code in this repository is licensed under the MIT License. See [LICENSE](LICENSE) for details.

The packaged libraries keep their own licenses, which your product must also follow:

- ImGuizmo, MIT License, [LICENSES/ImGuizmo.txt](LICENSES/ImGuizmo.txt)
- cimguizmo, MIT License, [LICENSES/cimguizmo.txt](LICENSES/cimguizmo.txt)
