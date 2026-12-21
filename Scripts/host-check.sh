#!/bin/bash
set -eu
cd "$(dirname "$0")/.."
d=".build/out/Products/Debug"
if [[ -f "$d/libCraftedTextField.a" ]]; then link=("-I" "$d" "-L" "$d" -lCraftedTextField)
else d="$(swift build --show-bin-path)"; link=("-I" "$d/Modules" "$d"/CraftedTextField.build/*.swift.o); fi
options=(-swift-version 6 -target "$(uname -m)-apple-macosx15.0" -parse-as-library -warnings-as-errors)
if [[ "${LOCAL_MACRO_FLAGS:-}" == 1 ]]; then options+=(-Xfrontend -disable-sandbox); fi
xcrun swiftc "${options[@]}" "${link[@]}" Scripts/HostCheck.swift -o "$d/HostCheck"
"$d/HostCheck"
