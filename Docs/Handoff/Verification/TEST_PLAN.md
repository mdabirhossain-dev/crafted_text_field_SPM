# Verification plan · CraftedTextField 2.0

The acceptance IDs refer to PROJECT_REQUIREMENTS.md. These checks are for the finished implementation. The standalone probe only checks SwiftUI symbol availability.

## Run the platform probe

From the handoff directory on an Apple silicon Mac with full Xcode selected, run the following.

```sh
xcodebuild -version
xcodebuild -showsdks
bash Verification/check-platforms.sh
```

The script creates a temporary module cache, type-checks a tiny SwiftUI view against the six SDK target triples with warnings treated as errors and removes that temporary cache. iPadOS shares the iOS SDK. This probe checks the native selection, focus, motion and feedback branches. A successful exit does not cover simulator interaction or hardware.

## Build the implemented package

After creating the source and test targets and copying the manifest to the root, run the following from the new repository.

```sh
swift package dump-package
swift build
swift test
swift build -c release
xcodebuild -list
xcodebuild -scheme CraftedTextField -showdestinations
xcodebuild -scheme CraftedTextField -destination 'generic/platform=iOS' CODE_SIGNING_ALLOWED=NO build
xcodebuild -scheme CraftedTextField -destination 'platform=macOS' build
xcodebuild -scheme CraftedTextField -destination 'generic/platform=tvOS' CODE_SIGNING_ALLOWED=NO build
xcodebuild -scheme CraftedTextField -destination 'generic/platform=watchOS' CODE_SIGNING_ALLOWED=NO build
xcodebuild -scheme CraftedTextField -destination 'generic/platform=visionOS' CODE_SIGNING_ALLOWED=NO build
xcodebuild -scheme CraftedTextField -destination 'platform=macOS,variant=Mac Catalyst' CODE_SIGNING_ALLOWED=NO build
```

Use the actual scheme printed by Xcode if its name differs. Build the importing sample independently. For UI tests, choose an installed simulator ID from the sample scheme's destinations. Use the lowest supported runtime where available plus the latest installed runtime. Never report an unavailable runtime as a pass.

## Unit fixture contract

`Cases.json` holds 34 test vectors with id, operation, input and expected. Put the file under the test target's Fixtures directory and register it with `.process("Fixtures")` on the test target or generate typed cases at test authoring time. Decode expected by operation, dispatch into production logic and assert equality. A test-only implementation of the same algorithm cannot validate the package.

| IDs | Interpretation |
| --- | --- |
| C01–C12 | Required and format verdicts. Use whole matching for regex and permit phone formatting characters. |
| C13–C16 | Expected ASCII string after OTP normalization and cap, preserving leading zeros. |
| C17–C19 | Count Swift Characters. Hard replacement uses zero-based, half-open grapheme offsets in the old value. Soft limits preserve all content. |
| C20–C24 | Validate at commit with a separate currency label. Compare Decimal using the supplied POSIX canonical string. Display excludes currency symbol. |
| C25–C28 | After one eligible clear, expected Boolean means undo is available. The deadline is exclusive. |
| C29 | Return the accepted revision number. Number edits from 1. Force obsolete checks to return despite cancellation. |
| C30–C31 | Return the ID receiving focus, independent of rule completion order. |
| C32–C34 | Compare the event list recorded by a fake feedback sink, independent of physical hardware. |

## Manual and UI scenarios

| ID | Procedure | Pass condition |
| --- | --- | --- |
| A01 | Run all builds and import the library into an independent app. Inspect deployment settings, especially Catalyst. | No missing symbols, accidental dependencies or target increase. |
| A02 | Add each preset with only a binding and necessary arguments. Apply a form theme then override one field. | Inherited values remain intact. Only the explicit property changes. |
| A03 | Capture 37 styles × 2 color schemes × empty, focused and invalid with deterministic inputs. Review all 222 at the same scale. | Every style is distinct. Exactly one field focus treatment. No clipping, duplicate placeholders or label overlap. |
| A04 | Edit in the middle, replace selections, paste a family emoji, compose Japanese, enter Bangla, dictate, undo and redo. | No premature truncation of marked text. Cursor and suffix survive. Binding changes once per accepted edit. |
| A05 | Delay the first async result, complete the third first, reset, remove a field and repeat with an external error. | Only active current results affect status. No stray progress, announcements or haptics. |
| A06 | Submit blank form twice rapidly. Disable first field. Reorder and remove the next one during validation. Correct and submit. | Focus respects current order. No stale or duplicate submission. |
| A07 | Verify undo at both deadline boundaries. Reveal a fake password, switch apps, return, clear and try undo. | Concealed on return. No package history for secrets. Ordinary undo expires correctly. |
| A08 | Paste localized OTP digits and use system AutoFill. Enter 0, fractional, oversized, negative and malformed values in two locales. | One OTP completion per revision. No lost zero, silent rounding or invalid-to-zero conversion. |
| A09 | Run all three motion and feedback policies, both Reduce Motion settings, and one real supported haptic device. | No shake under reduced motion, duplicate pulses or feedback while typing. Semantic messages remain. |
| A10 | Switch English → Bangla → Arabic during focus. Test RTL, VoiceOver, keyboard-only navigation, very large text, contrast and transparency. | Labels, actions and statuses read once in order. OTP stays logical. All actions remain reachable. |
| A11 | Compile the distinct generated examples. Profile 200 edits in 50 fields and 20 navigation cycles in Release. | Record edit p95, retained instances and regressions. Resolve leaks. |
| A12 | Use a synthetic marker as a secret. Inspect app logs, exported snippets, feedback metadata, clipboard output and snapshot attachments. | Marker absent outside intended editing and host binding paths. |

**Platform passes.** Check small phone and iPad split view, native Mac resizing and shortcuts, Catalyst keyboard focus, TV remote, watch input presentation and visionOS spatial interaction. For OTP on watch, verify the grouped fallback. Test every unavailable modifier in the appropriate compile branch.

**Traceability.** Record acceptance ID, build revision, toolchain, OS and device, exact command or reproduction steps, actual result, status and evidence location. Keep SDK-only, simulator and hardware results distinct. Do not capture real credentials in verification media.
