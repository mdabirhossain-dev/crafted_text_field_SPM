# Release verification · 21 December 2026

## Phone crash and interaction polish · 22 December 2026

- The reported simulator crash was captured in Xcode: `StringUTF16View.swift:368:
  Fatal error: String index is out of bounds`, in SwiftUI's platform text field update.
  The country-aware phone editor no longer synchronizes an explicit TextSelection
  during formatted value replacement. On UIKit platforms, text and caret replacement
  are atomic in a single UITextField. National edits are tested across all 64 country
  records.
- 54 XCTest methods passed. All seven SDK libraries and five Showcase executable
  links passed (watchOS Menu uses the inline fallback). Release build, native
  integration, 584-card hosting, 225 generated Swift views, nine published example
  blocks and strict format lint passed.
- Simulator UI suite includes phone country switching and grouped typing,
  and measured stacked overlay behavior without changing the next field's position.
  The corrected build passed all 13 UI tests with zero failures or skips on iPhone
  16 Pro / iOS 18.6. Showcase launched successfully afterward. Physical-device
  checks remain pending.

## Component-specific style expansion

- 48 shells × 9 categories, plus 27 OTP, 27 PIN, 11 secure, 11 search, 12 chip,
  8 autocomplete suggestion and 8 rich-text toolbar demos = **536** live cards.
  The native hosting harness mounted and measured every card. All four Trace names
  are present in both the shell catalog and segmented category lists.
- 50 XCTest methods passed; Release library build and native integration passed.
  Seven SDK deployment-target builds and five independent Showcase links passed.
  193 generated importing views and eight published Swift blocks compiled.
  Strict format lint passed.
- On iPhone 16 Pro/iOS 18.6 the first simulator test pass completed nine of eleven tests;
  PIN and Trace category search could be hidden. Force the navigation drawer search
  to be visible in category pages. The corrected build passed all **11 UI tests**
  with zero failures and zero skips; verified in the Xcode result bundle.
- Physical-device acceptance, haptics, VoiceOver and keyboard matrix remain pending.
  TV/Watch rich-text rendering is display-only.

## Advanced inputs and category catalog update

- 48 shells × 9 categories + 8 OTP segment demos + 8 PIN segment demos + 5 chip demos = 453 cards.
  Registry set equality and Trace search assertions pass. Scripts/check-gallery.sh mounts and measures
  every actual card in an AppKit hosting window.
- 49 XCTest methods passed; Release library build passed; all seven SDK builds and five Showcase
  executable links passed. 105 distinct generated examples and eight published Swift blocks compiled.
  Strict format lint, project plist validation and UI test SDK typecheck passed.
- Actual macOS Showcase navigation, Trace search/edit, chip insertion/removal and explicit autocomplete
  selection verified with desktop interaction. Final focus/reset/privacy fixes were rebuilt and checked
  in the native host and package suite.
- iOS UI tests were not executed for this revision: sandbox denies CoreSimulator service/cache access.
  Hardware checks remain pending. TV/Watch display attributed documents rather than enabling rich editing.

## Rail and Floating Edge update

- 48 identifiers in the same 16 families, including one new focus-or-content edge caption; all 20 legacy aliases retain their mappings.
- Debug XCTest: 44 passed; Release library build passed. Native Mac editing/marked-text/selection checks passed, including the new style. All 89 generated importing expressions compiled.
- All six SDK deployment floors plus iOS Simulator arm64 built; five independent Showcase client links passed.
- Captured 304 PNG states (288 base, 16 additional moving-label states). Compared the preceding 294 decoded images: 288 exact, six differences restricted to Rail. Reviewed light and dark Rail and Floating Edge contact sheets.
- All seven published Swift blocks compile and strict Swift format lint passes. The new Showcase UI test source typechecks against the iOS simulator SDK. The updated UI suite has not been executed: Xcode returned to the owner’s active project during setup, so the session was left untouched. Simulator verification below records the previous consolidation. Device-only verification remains pending by owner request.

## Prior style consolidation update

**Unreleased working copy.** The new requirements are implemented in the writable copy of the existing checkout, not in the live external-drive checkout. The incremental patch is preflighted against the live working tree, including uncommitted v2 sources and its Xcode active-architecture fix. No signing, tag, commit or push is part of this delivery.

| Criterion | Current evidence | Remaining verification |
| --- | --- | --- |
| C01 | 16 unique families, exactly 47 unique variants, set equality, 20 aliases, all raw round trips and unknown handling verified in generator and XCTest. | None for catalog data. |
| C02 | StyleDefaults exhaustively maps identifiers to typed surface/border/accent/symbol/caption properties. ResolvedAppearance is constructed once per layout and passed to Chrome and the same native editor. | Review additional styles using this same mapping. |
| C03 | LabelLift state matrix, prompt and title distinction, scale, focus/clear/Undo semantics, independent title and metrics, large/narrow fallback. Twelve added native state captures. | Device animation continuity and real keyboard/clipboard tests. |
| C04 | Actual path sample tests cover five progress values, mirrored origins, custom square/rounded/capsule geometry, resize and reversal. Full paths close; two deterministic LTR/RTL sheets show intermediate strokes. | Live interrupted focus animation on phone. |
| C05 | Native macOS host passed marked text composition, native selection, draft and event preservation across style, title, locale and motion changes; also retained OTP and form integration. Simulator regression checks cover clearing, external reset and Undo. | Physical keyboard and native mobile marked text. |
| C06 | 282 base captures (47 × 2 × 3), 12 additional moving-label states and five comparison sheets. Decoded sRGB comparison against original v2: **222/222 exact**, including all Floating references. Intermediate sheets inspected. | Phone and iPad visual comparison. |
| C07 | English/Bangla/Arabic resources, locale switch in native host, deterministic layout fallback, RTL path samples, accessibility previews and single editor preserved. | Real VoiceOver/Switch Control, contrast, transparency, larger type, RTL and reduced-motion settings on devices. |
| C08 | Motion policy, error shake gate, valid-revision code wave gate, cancellation, privacy and feedback tests passed. Mac form emitted one error cue. | Feel haptics and observe live wave cancellation, disabled/read-only and Reduce Motion on supported hardware. |
| C09 | Catalog search assertions include splitTrace, floatingOutline and animated border (legacy Corner Fold and Trace suggestions). Studio and gallery share typed selection, with 87 compiling expressions. All six Showcase UI tests passed on both iPhone simulators. | Physical clipboard review and source export. |
| C10 | SwiftPM Debug, Release, 42 XCTest methods including all 34 original vectors, six SDK floors plus iOS Simulator arm64, five separate Showcase links, 87 client examples, seven complete published Swift blocks, DocC conversion and clean Swift format lint. Both simulator UI suites passed. | Device-specific checks, including reference-phone performance. |

See [the physical-device acceptance checklist](DEVICE_CHECKLIST.md) for the remaining hardware-only scenarios.

The previous 37-case flat presentation is superseded by the 16 families. Existing API, alias mappings, platform floors and original archived handoff remain intact. All new settings and effects are optional; only explicit invalid validation adds a new shake to the established first-invalid form feedback.

### Simulator regression record

The shell cannot connect to CoreSimulatorService in this restricted environment; the Xcode GUI successfully built, installed and exercised the Showcase on separate simulators. The original iPhone 17/iOS 27.2 was reserved for the owner's unrelated active debug session, which was not interrupted. The Xcode 27.3 / Swift 6 environment and platform minimums are unchanged.

- iPhone 16 Pro/iOS 18.6: the first run passed 1/5 tests. Clear caused a stale UTF-16 index trap in the native platform text bridge. Gallery action identifiers were overwritten by parent identifiers, and opening search did not reliably establish focus.
- After guarding selection on text changes, correcting identifiers, and focusing the mounted search editor, the second run passed 5/6, including the newly added external reset case. Gallery search was not reachable after entering text in Studio.
- iPhone 17e/iOS 27.2: the first run of the corrected code passed 5/6. The gallery round-trip revealed that the software keyboard prevented the Styles tab from receiving the tap. A native keyboard-dismissal action in Studio and an explicit hittability assertion were added. The final Xcode run at 17:35:51 completed with **6 passed, 0 failed, 0 skipped** (verified in its XCResult metrics). This includes clear/retype, external reset, Undo, blank submit/exclusion, expandable search and the entire gallery-to-Studio alias/style transfer.
- iPhone 16 Pro/iOS 18.6: the final Xcode run at 17:38:59 completed with **6 passed, 0 failed, 0 skipped** (verified in its XCResult metrics). Both runs exercise the same final Showcase sources.

Xcode's result bundle records two debugger diagnostics (empty dSYM for the Debug simulator executable and teardown with code 9); no build error or test failure is present in the final iOS 27.2 result. The standalone library builds treated compiler warnings as errors. No physical iPhone app was installed or tested, at the owner's request. The standalone simulator library and executable also linked with deployment floor iOS 18.0 and SDK 27.3.

A Release Mac benchmark with 50 fields, 200 edits and 20 mount/removal cycles measured 2.022 ms median, 2.693 ms p95, 9.616 ms maximum while platform builds were active. It recorded exactly 200 writes and 200 edit events and no retained forms, controls or hosts. The pre-simulator-fix Release run after the single-resolution layout refactor measured 2.442 ms median, 2.949 ms p95, 16.585 ms maximum. The selection safety change retains AppKit's projected binding (the native host regression test demonstrated safe external replacement) and guards the UIKit selection bridge. Concurrent simulator boot/debug runs had significantly higher p95 timings (137.786 and 61.325 ms before the AppKit fast path; 15.032 and 10.445 ms afterward). After the Showcase simulator tests and concurrent build activity ended, the final Release repeat measured **1.952 ms median, 2.264 ms p95, 17.273 ms maximum**, with exactly 200 writes/200 edit events, the 50-field form released and zero retained forms, controls or hosts after 20 cycles. These are Mac measurements, not the required reference-iPhone timing.

## Archived baseline verification

The following is the earlier 37-style v2 implementation's historical record.

**Unreleased.** The package, native Mac harness and SDK builds passed the automated checks below. The remaining runtime and hardware checks prevent full acceptance.

| Environment | Recorded value |
| --- | --- |
| Source | CraftedTextField 2.0 working snapshot against starter commit `25bfb508b41bae205670833c3bfdbe0e0e936706` |
| Host | Apple silicon, arm64, macOS 27.3 (26C62) |
| Tools | Xcode 27.3 (27C47), Apple Swift 6.4.4, Swift 6 mode, tools 6.0 |
| Build settings | Debug and Release, no signing, compiler warnings treated as errors |
| Test data | Synthetic email, code and composition fixtures, local deterministic availability service |

## Acceptance matrix

See [the test plan](../Docs/Handoff/Verification/TEST_PLAN.md) for the original procedures and [reproduction commands](../CONTRIBUTING.md). A partial result identifies the untested part of the criterion. One XCTest method loops over all 34 supplied vectors. The vectors are included in the suite total of 32 test methods.

| ID | Status | Evidence | Remaining check |
| --- | --- | --- | --- |
| A01 | Partial | SwiftPM dump, Debug, Release and six [library builds](../Scripts/check-sdks.sh) passed. The [importing app](../Scripts/check-client.sh) linked on four targets. | Xcode project build, packaging and runtime launch under the standard project resolver. |
| A02 | Passed | [Client contracts](../Examples/ClientContracts.swift), [email preview](../Examples/EmailPreview.swift), 13 preset expressions, standalone email test and custom decoration. | Repeat when adding a public modifier. |
| A03 | Partial | [222 native captures](DESIGN.md) across 37 selectable styles, two appearances and three states. All files have distinct PNG encodings. Inspected contact sheets and corrected active-state and layout issues. | Repeat visual and native focus inspection on physical displays, including small phone and iPad split view. |
| A04 | Partial | [Replacement tests](../Tests/CraftedTextFieldTests/PipelineTests.swift) cover graphemes, selection and suffixes. [Mac host](../Scripts/HostCheck.swift) passed native replacement, deletion, Japanese marked text and emoji commit through submit. | Physical keyboard shortcuts, dictation, system undo and redo, real Japanese and Bangla input methods. |
| A05 | Passed | [Rule and concurrency tests](../Tests/CraftedTextFieldTests/ConcurrencyTests.swift), [fixture dispatch](../Tests/CraftedTextFieldTests/HandoffTests.swift) and pipeline tests cover optional values, password whitespace, warnings, local-first checks, regex, cancellation, retry, dependencies, progress delay and A → B → A. | Exercise backend-specific checks in the integrating app. |
| A06 | Passed on Mac | [Form tests](../Tests/CraftedTextFieldTests/FormTests.swift) and native host passed ordered errors and focus, disabled controls, membership changes, duplicate IDs, rapid double submit, server revision checks and resets. | Device scrolling, keyboard and focus transfer. |
| A07 | Partial | Fake clock checks include the exclusive five-second deadline, one-time consumption, cancellation and protected inputs. [UI tests](../Examples/Showcase/ShowcaseUITests/ShowcaseUITests.swift) compile. | Run clear and Undo UI flow, blur, reveal and background reconcealment with synthetic data. |
| A08 | Partial | Native OTP paste converted Bangla digits to 012345. Replacement, deletion and one completion per full revision passed. Decimal parsing, precision, invalid drafts and localized sign round trips passed. | Physical AutoFill and VoiceOver navigation of the single code control. |
| A09 | Partial | Motion policy assertions, fixture cases C32–C34 and injected sink check one error for a failing form. | Inspect live reduced motion and feel each eligible cue on supported hardware. |
| A10 | Partial | Bundle lookups, key coverage, Arabic plurals, fallback, SwiftUI locale change with focus preserved and compact/RTL preview clients passed compilation or host tests. | VoiceOver, Switch Control, large text, increased contrast, reduced transparency, RTL and keyboard-only manual checks. |
| A11 | Partial | 72 unique generated views compiled, five published examples type-checked, DocC converted with warnings as errors. Release benchmark below. | Xcode app launch and reference-phone Instruments run. |
| A12 | Partial | Synthetic marker test verifies event metadata and history. Generator receives configuration and creates empty bindings. The Copy Swift action uses that generated source. Snapshots only contain sample email fields. No production print calls. | Inspect real-device pasteboard, logs and diagnostic attachments through a complete secure-entry session. |

## Destinations

The [standalone symbol probe](../Docs/Handoff/Verification/check-platforms.sh) passed. The separate full builds below compiled the package with the SwiftPM-generated resource accessor. The client column covers importing Swift files. Linked means Swift compiled and linked the Showcase app sources using the SDK. No App Store build, signed bundle or installed application is implied.

| Deployment floor | Library and previews | Showcase | Runtime |
| --- | --- | --- | --- |
| iOS 18 arm64 | Passed | Linked | iPhone runtime blocked |
| iPadOS 18 arm64 | Same iOS SDK | Same binary | Separate iPad layouts pending |
| Mac Catalyst 18 arm64 macabi | Passed independently | Linked | Keyboard and pointer pending |
| macOS 15 arm64 | Passed | Linked | macOS 27.3 AppKit host passed. macOS 15 pending. |
| tvOS 18 arm64 | Passed | Importing preview client | Remote and input sheet pending |
| watchOS 11 arm64_32 | Passed | Importing preview client | Grouped entry and compact presentation pending |
| visionOS 2 arm64 | Passed | Linked | Gaze, pinch, input and sensory fallback pending |

The project plist and shared scheme passed `plutil -lint` and `xmllint --noout`. The iOS XCTest UI source type-checked against the simulator SDK. The following host restrictions remain.

- `xcodebuild -list` and `xcodebuild -scheme CraftedTextField -showdestinations` did not discover the Swift package in this restricted session. Project listing and an unsigned Showcase build reached local package resolution, where manifest diagnostics could not be written and the nested sandbox reported `sandbox_apply: Operation not permitted`.
- `xcrun simctl list devices available` could not connect to CoreSimulatorService. No simulator UI tests ran. No physical device, assistive session or Instruments recording was available.
- Direct SwiftPM runs used the local `--disable-sandbox` option for this trusted checkout with module caches in the writable workspace. The test environment reported read-only global SwiftPM caches. The direct compiler scripts used `LOCAL_MACRO_FLAGS=1` for the bundled Swift macros here. Standard commands in the contribution guide omit those host-specific options.
- A repeated incremental symbol build failed while opening a libtool dependency file. A clean SwiftPM rebuild and repeat of symbol graph extraction, DocC, SDK builds and client links passed.

## Generated examples

The [generator driver](../Scripts/Generate.swift) asserts expression uniqueness before wrapping views, then compiles [the entire matrix](Generated/CompiledExamples.swift) as a client. The 72 examples comprise 37 style selections, 13 presets, five validation variants, six locale and appearance combinations, six customization examples, four forms and one escaping case with interpolation, quotes, tabs, newlines and backslashes. [Studio](../Examples/Showcase/Showcase/SourceGenerator.swift) uses the same typed configuration for the demo and generated source.

## Performance and lifetime

[Benchmark.swift](../Scripts/Benchmark.swift) links the Release product with `-O`. Each run mounts 50 eager SwiftUI fields in an NSHostingView, verifies the last registration, focuses the first native field editor and measures 200 insertions with ContinuousClock. Each call includes synchronous native insertion and binding work. The timer excludes the yield, eventual drawing and remote work. Samples are sorted and p95 is the 190th result. Each run recorded 200 writes and 200 edit events.

| Isolated Mac run | Median ms | p95 ms | Maximum ms | Retained forms, handles, hosts after 20 cycles |
| --- | ---: | ---: | ---: | --- |
| 1 | 1.782 | 1.948 | 10.387 | 0, 0, 0 |
| 2 | 1.772 | 2.007 | 7.803 | 0, 0, 0 |
| 3 | 1.791 | 2.054 | 7.485 | 0, 0, 0 |

Each 50-field form released. The weak reference checks cover the measured types in 20 subsequent mount and removal cycles. A separate run concurrent with builds reached 4.433 ms p95, so the table reports idle-host measurements separately. This is a regression baseline. The specified **under 4 ms p95 on a named reference iPhone** remains unmeasured.

For device verification, run the Release Showcase with Time Profiler and Allocations, open Recipes → 50-field performance lab, enter 200 edits and repeat 20 push and pop cycles. Record hardware, OS, component-only synchronous p95, dropped frames, task counts and retained objects. Inspect lifetimes after navigation, including validation and undo tasks. Complete the remaining [manual scenarios](../Docs/Handoff/Verification/TEST_PLAN.md) before release.
