#!/bin/bash
# Compile complete published views as a separate client of the debug product.
set -euo pipefail
cd "$(dirname "$0")/.."
d=".build/out/Products/Debug"
if [[ ! -f "$d/CraftedTextField.swiftmodule/$(uname -m)-apple-macos.swiftmodule" && ! -f "$d/libCraftedTextField.a" ]]; then
    d="$(swift build --show-bin-path)"
fi
catalog=Sources/CraftedTextField/CraftedTextField.docc
cmp Documentation/DEVELOPER_GUIDE.md "$catalog/FieldIntegration.md"
awk '
    /^```swift$/ { first=1; next }
    /^```$/ { first=0; includeBlock=0; next }
    first { includeBlock = ($0 ~ /^import /); if (includeBlock) count++; first=0 }
    includeBlock { print }
    END { if (count < 5) exit 1; print "// Checked " count " complete Swift blocks" }
' README.md "$catalog"/*.md > "$d/Published.swift"
options=(-parse-as-library -typecheck -warnings-as-errors -target "$(uname -m)-apple-macosx15.0" -swift-version 6)
if [[ "${LOCAL_MACRO_FLAGS:-}" == 1 ]]; then options+=(-Xfrontend -disable-sandbox); fi
xcrun swiftc "${options[@]}" -I "$d" -I "$d/Modules" "$d/Published.swift"
tail -1 "$d/Published.swift"
