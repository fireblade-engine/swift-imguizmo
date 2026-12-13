#!/usr/bin/env bash
# cimguizmo has no version of its own (decision 0123): a release takes the Dear ImGui version it is built
# against, read from the swift-imgui pin in Package.swift (PATCH = upstream patch x 100 + revision).
set -euo pipefail
version=$(sed -n 's/.*swift-imgui.git", exact: "\([^"]*\)".*/\1/p' Package.swift)
[[ "$version" =~ ^([0-9]+)\.([0-9]+)\.([0-9]+)$ ]] || { echo "error: no swift-imgui pin in Package.swift" >&2; exit 1; }
echo "${BASH_REMATCH[1]}.${BASH_REMATCH[2]}.$((BASH_REMATCH[3] / 100))"
