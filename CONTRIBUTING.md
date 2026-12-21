# Development and checks

Use a Mac with full Xcode selected. Run the commands in this guide from the directory containing Package.swift. The package uses Swift tools 6.0 and Swift 6 language mode. The cross-platform scripts target Apple silicon with the six SDKs installed. Scripts use local tools and do not sign, publish or download dependencies.

## Baseline

```sh
xcodebuild -version
xcodebuild -showsdks
bash Docs/Handoff/Verification/check-platforms.sh
swift package dump-package
swift build -Xswiftc -warnings-as-errors
swift test -Xswiftc -warnings-as-errors
swift build -c release -Xswiftc -warnings-as-errors
```

The probe checks selected SDK symbols. The actual package checks below use the library sources and the SwiftPM resource accessor. Start with a Debug build. If a stale incremental build reports missing dependency files, clean the package and rebuild.

```sh
bash Scripts/check-sdks.sh
bash Scripts/check-client.sh
bash Scripts/check-docs.sh
bash Scripts/check-examples.sh
bash Scripts/host-check.sh
bash Scripts/benchmark.sh
```

- `check-sdks.sh` emits seven static archives (six platform floors and the iOS Simulator target) and type-checks three clients at the target floors. `check-client.sh` links the separate Showcase sources against five of those archives. Set the same SDK_OUTPUT directory for both if overriding the default.
- `check-docs.sh` type-checks complete import-led Swift blocks from the README and DocC and compares the two developer guide copies.
- `check-examples.sh` runs the Studio generator, asserts catalog coverage, alias discovery and example uniqueness, and compiles the resulting views. Keep the generated Examples.swift in the Debug build directory in sync with [CompiledExamples.swift](Documentation/Generated/CompiledExamples.swift).
- `host-check.sh` exercises real SwiftUI controls in a macOS window. `benchmark.sh` links the Release product and requires the Release build first. Both require a Mac window session.
- `bash Scripts/capture.sh` refreshes the 304 [native captures](Documentation/Snapshots) and comparison sheets, including deterministic LTR/RTL motion frames. Review the diff alongside [the guide](Docs/Handoff/VISUAL_GUIDE.html). Change the design implementation, tests and design notes together. Keep the original handoff unmodified.

## Xcode and device checks

```sh
xcodebuild -list
xcodebuild -scheme CraftedTextField -showdestinations
xcodebuild -project Examples/Showcase/Showcase.xcodeproj -list
xcodebuild -project Examples/Showcase/Showcase.xcodeproj -scheme Showcase -showdestinations
xcodebuild -project Examples/Showcase/Showcase.xcodeproj -scheme Showcase \
    -destination 'platform=macOS' CODE_SIGNING_ALLOWED=NO build
xcrun simctl list devices available
```

Select an installed, unused iPhone simulator. Set SIMULATOR_ID to its identifier, then repeat on an iPad. The UI test target exercises blank submission, disabled fields, clear and Undo, external reset, motion editing, search expansion and family discovery. Use a separate simulator if another application is under active debugging.

```sh
xcodebuild -project Examples/Showcase/Showcase.xcodeproj -scheme Showcase \
    -destination "platform=iOS Simulator,id=$SIMULATOR_ID" -parallel-testing-enabled NO test
```

Use [the original destination matrix and manual scenarios](Docs/Handoff/Verification/TEST_PLAN.md) for full Xcode builds, the oldest available runtime and the newest runtime. Complete the [physical-device checklist](Documentation/DEVICE_CHECKLIST.md) with authorized hardware. Include device name, OS, steps, result and remaining issues in [the verification report](Documentation/VERIFICATION.md). Never infer a hardware pass from SDK compilation or simulator tests. Use synthetic data for accessibility, clipboard, AutoFill and capture checks.

## DocC and style

Open the package in Xcode and choose **Product → Build Documentation**. To check the catalog on the command line, use the symbol graph directory printed by SwiftPM. The example below shows the location used by the Xcode 27.3 build system.

```sh
swift package dump-symbol-graph --skip-synthesized-members
xcrun docc convert Sources/CraftedTextField/CraftedTextField.docc \
    --additional-symbol-graph-dir .build/out/symbolgraph \
    --output-dir .build/CraftedTextField.doccarchive --warnings-as-errors
swift format lint --recursive Sources Tests Examples Scripts
```

Keep the module dependency-free. Put UI coordination on the main actor and pass only Sendable values to validation work. Add deterministic regression cases for changed edit, form, clock or cancellation behavior. Give each new public entry a DocC comment and a call site in an importing client. Keep sample behavior out of the product. The [developer guide](Documentation/DEVELOPER_GUIDE.md) shows how to add a style and a rule.

Update [progress](PROGRESS.md) and the [changelog](CHANGELOG.md). Keep release signing, license, Git pushes and tags for the project owner.
