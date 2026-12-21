#!/bin/bash
set -eu
cd "$(dirname "$0")/.."
d="$(swift build --show-bin-path 2>/dev/null || true)"
if [ -f .build/out/Products/Debug/libCraftedTextField.a ]; then d=.build/out/Products/Debug; fi
if [ -z "$d" ]; then echo 'Run swift build first.'; exit 1; fi
if [ -f "$d/libCraftedTextField.a" ]; then link=("-I" "$d" "-L" "$d" -lCraftedTextField)
else link=("-I" "$d/Modules" "$d"/CraftedTextField.build/*.swift.o); fi
xcrun swiftc -parse-as-library -swift-version 6 -target "$(uname -m)-apple-macosx15.0" "${link[@]}" Scripts/Capture.swift -o "$d/Capture"
"$d/Capture" "${1:-Documentation/Snapshots}"
xcrun swiftc -parse-as-library -swift-version 6 -target "$(uname -m)-apple-macosx15.0" "${link[@]}" Scripts/Compare.swift -o "$d/Compare"
"$d/Compare"
xcrun swiftc -parse-as-library -swift-version 6 -target "$(uname -m)-apple-macosx15.0" "${link[@]}" Scripts/MotionFrames.swift -o "$d/MotionFrames"
"$d/MotionFrames"
