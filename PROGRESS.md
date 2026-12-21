# Implementation record

## Baseline
Inspected the local 2.0 sample, package skeleton, PROJECT_REQUIREMENTS.md, VISUAL_GUIDE.html and FieldAnatomy.png. The project directory was empty, so work lives in a standalone package. No publishing or signing changes. Retained the sample's FieldRule contract and its nine passing tests. Added Swift tools 6.0, explicit deployment floors, bundled strings and an importing client. Dumped the manifest and built with SwiftPM.

## Email vertical slice
Built a one-binding email field with a plain native editor, full-shell focus, validation on blur and expiring undo. Twelve tests passed. The separate email preview type-checked as an importing macOS client.

## Input and validation
Added Character-aware replacement, locale-specific Decimal processing, Unicode digit conversion, ordered rules, dependency tracking and a cancellable validation engine. Eighteen tests passed including a suspended first request completed after a newer A → B → A edit. Extracted colors, geometry and timings from the HTML guide.

## Presets, forms and style system
Implemented native presets and guards, preset and form modifiers, 37 shell treatments, one-shot feedback and an injectable validation clock. Recovered and reviewed the original handoff under Docs/Handoff. Its requirements and HTML match the previously inspected copies byte for byte. The developer guide added typed verdict, limit, opaque content and report APIs. The standalone probe passed at six floors. The first actual SDK run identified onHover on TV and Watch. Guarded it and built all six library archives and importing gallery clients with warnings as errors. Added 34 vector tests. First run exposed ambiguous optional promotion in the explicit-hide test, corrected by specifying the resolved type.

## Verification record · 21 December 2026

The supplied handoff is preserved under Docs/Handoff. The target repository baseline is main at `25bfb508b41bae205670833c3bfdbe0e0e936706`. Its original .gitignore is preserved. The scaffold's greeting and empty test are replaced by the field library and test suite. See [migration](Documentation/MIGRATION.md) for the manifest and v2 mapping.

| Milestone | Status | Changed paths | Command and destination | Result or blocker | Next action |
| --- | --- | --- | --- | --- | --- |
| 0 · Baseline | Verified | Package.swift, Resources, Examples | Platform probe, manifest dump, SwiftPM build, client and translation tests on Mac | Import and bundle lookup passed. Six SDK probes passed. | Repeat across toolchains when changing minimums. |
| 1 · Email | In progress | Public, Configuration, Editing, Rendering, Examples/EmailPreview.swift | swift test and Scripts/host-check.sh on Mac | Native editing, focus, error correction and undo policy passed. Phone UI automation unavailable. | Run the two Showcase UI tests and check touch and keyboard navigation on phone and Mac. |
| 2 · Rules | Verified | Validation, Editing/Replacement.swift, Formatting, Tests | swift test on Mac | All 34 handoff cases passed, including stale completion and virtual clock cases. | Keep race and clock tests with policy changes. |
| 3 · Presets | In progress | Public, Platform, Feedback, Examples/ClientContracts.swift | Scripts/check-sdks.sh, Scripts/host-check.sh, swift test | Preset clients compiled. Negative cases, OTP paste and replacement, amount precision and secret exclusion passed. | Check native AutoFill, visibility changes and backgrounding on physical devices. |
| 4 · Forms | Verified | Forms, Tests/FormTests.swift, Scripts/HostCheck.swift | swift test and Scripts/host-check.sh on Mac | Concurrent taps, stale attempts, reordering, removal, ordered invalid focus, eligibility, reset and submit passed. | Repeat keyboard and scroll interactions on mobile. |
| 5 · Appearance | In progress | Rendering, Feedback, Documentation/Snapshots | Scripts/capture.sh and swift test on Mac | 222 captures. Removed duplicate active treatments for Plain and Underline and adjusted rounded edges and inline placement. Pulse and motion policy tests passed. | Review live transitions at narrow widths and verify tactile feedback. |
| 6 · Destinations | In progress | Platform, Resources, Examples, Scripts | Scripts/check-sdks.sh and Scripts/check-client.sh on Apple silicon | All six library archives passed and four Showcase binaries linked. Xcode package discovery and CoreSimulator access blocked. | Run minimum and current runtimes, hardware, keyboard and VoiceOver checks. |
| 7 · Client and release | In progress | Examples/Showcase, README, Documentation, DocC, Scripts | Scripts/check-examples.sh, Scripts/check-docs.sh, DocC convert and benchmark.sh | 72 distinct generated views, five published code blocks, 32 XCTest methods and DocC passed. Release Mac benchmark recorded. | Complete iPhone Instruments and the remaining release gates. |

## Later fixes

New regression tests first exposed rejected negative amounts when Foundation produced a directional prefix or a localized minus. Parsing now recognizes the locale's leading sign without stripping internal punctuation. Round trips pass for Arabic, Bangla, English, German and Swedish. The old sample's 20 renamed style identifiers and disabled-motion spelling now resolve from saved strings.

The native host test also exercises a Japanese marked draft exceeding the hard limit before the final two characters are selected, and a submission containing a mid-string emoji replacement. Both passed. A transient libtool dependency-file error during symbol extraction cleared after a clean build. DocC then completed with warnings treated as errors. See [the release matrix](Documentation/VERIFICATION.md) for platform limits and reproduction commands. No distribution action has been taken.


## Style consolidation and motion update · 21 December 2026

- Read the added consolidation handoff and compared the live 37-style source with the staged motion additions. Started from the exact live checkout and selectively brought the motion work into the writable working copy.
- Centralized the 47 style names into typed defaults and shared the native layout, symbol, perimeter, underline and caption rendering. Preserved 20 aliases, all existing cases and their ordering, and the legacy Adaptive mapping.
- Implemented the 16-family Showcase catalog, search aliases and phrase matching, independent title and metric controls, source generation, motion comparison and supporting demos. Added explicit validation shake and revision-bound code wave. Included Motion Gallery in the Xcode target.
- Added/extended XCTest, native host and importing clients, UI flow source tests and previews. Updated active docs/tokens and DocC; archived handoff files were not edited.
- Reference captures: 294 total, including 282 base states, 12 moving-label states and two progress sheets. All 222 original decoded images match exactly.
- The six deployment-floor builds plus iOS Simulator arm64 passed, and five Showcase binaries linked. See the [consolidation verification matrix](Documentation/VERIFICATION.md) for the actual results and remaining simulator and hardware checks. The incremental patch is for the live external-drive checkout, which remains read-only to this session.

## Simulator regression fixes · 21 December 2026

- The first actual run on iPhone 16 Pro/iOS 18.6 (separate from the user's active iPhone 17) exposed a stale UTF-16 selection crash on clear, a gallery accessibility identifier collision, and a search focus issue. The initial run passed one of five UI tests.
- Invalidate native selection before programmatic changes and reject out-of-bounds native selection indices before forwarding them to SwiftUI. Preserve valid native ranges, including multi-code-unit graphemes. Added selection and external-reset regressions; native Mac editing and all 42 package tests pass.
- Correct gallery identifiers, request search focus through the mounted field control, and keep mobile gallery search available after a Studio transfer. A second iOS 18.6 run passed five of six tests before the final gallery discoverability change.
- Added native keyboard dismissal in Studio so the tab bar remains reachable after editing; the gallery test now verifies its hit target before transferring the next style. Final Xcode XCResult records for iPhone 17e/iOS 27.2 and iPhone 16 Pro/iOS 18.6 each contain six successes, no failures and no skips. The original iPhone 17 session remained untouched.
- The final post-simulator Release Mac repeat measured 2.264 ms p95, with exactly 200 writes, 200 edit events and zero retained forms, controls and hosts. The reference-iPhone measurement remains pending.
- The owner declined physical-device installation. Record hardware-only checks in [the device checklist](Documentation/DEVICE_CHECKLIST.md), rather than attributing those results to simulator runs.

## Rail spacing and Floating Edge · 21 December 2026

- Rail grows inside the border with a capped height and inset geometry; the new Floating Edge combines a moving caption with a top-edge cutout. The original native editing hierarchy and existing title behaviors remain in place.
- Extended the style catalog, generated examples, preview, native host and geometry tests. All 44 XCTest methods, 89 examples, Debug/Release and the SDK/client matrix passed. Compared 294 previous captures: 288 pixel-exact and six intentional Rail changes.

## Advanced inputs and category gallery · 21 December 2026

- Added token/tag/chip input, native attributed rich text, autocomplete/combo and dedicated search, plus independent OTP/PIN segment appearance. Preserved the 48 shell identifiers and 20 compatibility aliases.
- Showcase Styles navigates nine input categories. Each exposes 48 separate live demos in 16 families; OTP and PIN each add eight segment demos, and tokens add five chip demos. Total: 453 individually mounted preview cards. All four Trace variants are directly visible in their family and via search.
- Studio carries the selected shell, compatible preset, segment appearance and code length; ordinary and protected previews have independent local drafts.
- SwiftPM Debug: 49 passing tests; Release build passed. All seven SDK builds and five Showcase client links passed. Compiled 105 generated views and eight published Swift code blocks. Strict format lint and UI test SDK typechecking passed.
- Mac native host integration passed; Scripts/check-gallery.sh mounted and measured all 453 cards. Launched the actual native Showcase via desktop UI and verified category navigation, Trace search/edit, chip insertion/removal and explicit autocomplete selection. The final follow-up hardened combo focus handling, rich-editor undo privacy and preview reset; final native host and package checks passed.
- Xcode simulator service and user-cache writes were blocked. Simulator UI tests are typechecked, not executed; hardware validation remains pending. No changes committed, pushed, tagged or signed. Live Common Files checkout remains read-only; deliver a preflighted patch.


## Independent component style expansion · 21 December 2026

- Add 19 new OTP/PIN segment appearances (27 total), including Trace, Split Trace,
  Gradient Trace, Corner Trace, grouped, badge and focus sweep. All are separate from
  the 48 shared shells and retain one native editor.
- Add secure-field and search layout enums (11 cases each), autocomplete suggestion
  and rich-text toolbar enums (8 each), and expand chips to 12 appearances.
  Preserve the existing theme API, shell choices, and privacy behavior.
- Category gallery now mounts 536 distinct demos; code, secure and search choices can
  transfer to Studio. 193 generated views compile; all 50 package tests, seven SDK
  target builds, five Showcase links, native hosting/integration and Release build pass.
- First simulator UI pass: nine of eleven passed. Forced category search to remain
  visible on iOS. The second iPhone 16 Pro/iOS 18.6 UI suite passed all 11 tests,
  with zero failures and skips. No commit or push.

## Field interaction refinements · 22 December 2026

- Implemented leading flag/country code and searchable attached country panel, national
  digit formatting, configurable phone metadata and fixed-prefix compatibility.
- Added automatic and selectable completion animation treatments, timing, native menu
  and floating/inline suggestion presentation, clear-button styles, trailing action ordering
  and Center Underline resting marker removal. Added a dedicated phone category with 48 shells.
- Swift package Debug build completed. Xcode built and launched Showcase on iPhone 16 Pro
  (observed running). Formal tests, updated generated example compilation and broader
  SDK/host checks were deferred until the owner's review and approval; see the final verification below.

## Phone crash and interaction polish · 22 December 2026

- Captured the native SwiftUI UTF-16 index trap in the paused Xcode session.
  Removed explicit selection binding and index writes from grouped phone input.
  A single UIKit text field commits display text and caret atomically on iOS and
  visionOS. Extracted a pure national edit policy for all 64 included countries.
- Added real 8/12/17 pt PIN dots and asterisk choice, independent red required
  asterisks, and floating overlay suggestions with content-measured height and
  nested-card elevation. Added watchOS inline menu fallback and interactive recipe.
- 54 package tests, all seven SDK builds, five independent Showcase links, Release
  build, native integration and 584-card host check passed. 225 generated views
  and nine published Swift blocks compiled. The corrected iPhone 16 Pro / iOS 18.6
  regression suite passed all 13 UI tests, zero failures or skips; Showcase launched
  successfully afterward. Physical-device acceptance remains pending.
