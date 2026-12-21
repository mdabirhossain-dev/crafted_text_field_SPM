#!/bin/bash
set -eu
cd "$(dirname "$0")/.."
out="${SDK_OUTPUT:-$PWD/.build/sdk-check}"
status=0
client() {
  local sdk target d
  sdk=$(xcrun --sdk "$1" --show-sdk-path)
  target="$2"; d="$out/$target"
  options=(-swift-version 6 -warnings-as-errors -parse-as-library -module-cache-path "$out/cache" -target "$target" -sdk "$sdk" -I "$d" -L "$d")
  if [[ "$target" == *macabi ]]; then
    options+=(-F "$sdk/System/iOSSupport/System/Library/Frameworks" -I "$sdk/System/iOSSupport/usr/include" -L "$sdk/System/iOSSupport/usr/lib")
  fi
  if [[ "${LOCAL_MACRO_FLAGS:-}" == 1 ]]; then options+=(-Xfrontend -disable-sandbox); fi
  if SDKROOT="$sdk" xcrun swiftc "${options[@]}" -lCraftedTextField Examples/Showcase/Showcase/*.swift -o "$d/Showcase" > "$d/app.log" 2>&1;then
    echo "$target linked"
  else
    status=1;head -12 "$d/app.log"
  fi
}
client macosx arm64-apple-macosx15.0
client iphoneos arm64-apple-ios18.0
client iphonesimulator arm64-apple-ios18.0-simulator
client macosx arm64-apple-ios18.0-macabi
client xros arm64-apple-xros2.0
exit "$status"
