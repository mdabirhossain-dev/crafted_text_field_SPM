#!/bin/bash
# Run on Apple silicon with Xcode selected. No simulator, signing or network required.
set -eu
cd "$(dirname "$0")"
cache=$(mktemp -d "${TMPDIR:-/tmp}/CraftedProbe.XXXXXX")
trap 'rm -rf "$cache"' EXIT
fail=0
probe() {
    printf '%-20s %s\n' "$1" "$2"
    local sdk
    sdk=$(xcrun --sdk "$1" --show-sdk-path) || { fail=1; return; }
    shift
    if [[ "$1" == *-macabi ]]; then
        set -- "$@" -F "$sdk/System/iOSSupport/System/Library/Frameworks" -I "$sdk/System/iOSSupport/usr/include"
    fi
    xcrun swiftc -typecheck -warnings-as-errors -swift-version 6 -sdk "$sdk" \
        -module-cache-path "$cache" -target "$@" PlatformProbe.swift || fail=1
}
probe macosx arm64-apple-macosx15.0
probe iphoneos arm64-apple-ios18.0
probe macosx arm64-apple-ios18.0-macabi
probe appletvos arm64-apple-tvos18.0
probe watchos arm64_32-apple-watchos11.0
probe xros arm64-apple-xros2.0
exit "$fail"
