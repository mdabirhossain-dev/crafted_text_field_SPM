#!/bin/bash
# Build real static libraries using the SwiftPM-generated resource accessor.
set -eu
cd "$(dirname "$0")/.."
out="${SDK_OUTPUT:-$PWD/.build/sdk-check}"
mkdir -p "$out"
accessor=$(find .build -type f -name 'resource_bundle_accessor.swift' -path '*CraftedTextField*' ! -path '*Tests*' | head -1)
if [[ -z "$accessor" ]]; then echo "Run swift build first." >&2; exit 1; fi
sources=(Sources/CraftedTextField/*/*.swift "$accessor")
result=0
build_sdk() {
    local sdk target destination
    sdk=$(xcrun --sdk "$1" --show-sdk-path)
    target="$2"
    destination="$out/$target"
    mkdir -p "$destination"
    options=(-sdk "$sdk" -target "$target" -swift-version 6 -warnings-as-errors -module-cache-path "$out/cache" -parse-as-library)
    if [[ "$target" == *macabi ]]; then
        options+=(-F "$sdk/System/iOSSupport/System/Library/Frameworks" -I "$sdk/System/iOSSupport/usr/include")
    fi
    if [[ "${LOCAL_MACRO_FLAGS:-}" == 1 ]]; then options+=(-Xfrontend -disable-sandbox); fi
    printf '%s ' "$target"
    if xcrun swiftc "${options[@]}" -module-name CraftedTextField -emit-module -emit-module-path "$destination/CraftedTextField.swiftmodule" -whole-module-optimization -emit-library -static -o "$destination/libCraftedTextField.a" "${sources[@]}" > "$destination/build.log" 2>&1 &&
        xcrun swiftc "${options[@]}" -I "$destination" -typecheck Examples/EmailPreview.swift Examples/FieldGallery.swift Examples/ClientContracts.swift >> "$destination/build.log" 2>&1; then
        echo PASS
    else
        echo FAIL
        head -10 "$destination/build.log"
        result=1
    fi
}
build_sdk macosx arm64-apple-macosx15.0
build_sdk iphoneos arm64-apple-ios18.0
build_sdk iphonesimulator arm64-apple-ios18.0-simulator
build_sdk macosx arm64-apple-ios18.0-macabi
build_sdk appletvos arm64-apple-tvos18.0
build_sdk watchos arm64_32-apple-watchos11.0
build_sdk xros arm64-apple-xros2.0
exit "$result"
