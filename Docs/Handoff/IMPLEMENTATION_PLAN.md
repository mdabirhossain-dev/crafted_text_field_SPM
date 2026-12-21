# Implementation plan · CraftedTextField 2.0

Work in small vertical slices. At the end of each milestone, update the progress record and run the relevant checks. Continue automatically into the next feasible stage. A platform unavailable on the current machine stays in the verification matrix.

## 0 · Baseline and scaffolding

- Inspect the tree and working changes. If a v2 sample exists, inventory initializer labels, modifiers, style cases, localization, existing tests and reference screens. Record the mapping to the 37 proposed entries.
- Use the manifest template in Reference. Create Sources/CraftedTextField/Resources with English, Bangla and Arabic resources, Tests/CraftedTextFieldTests and a client Xcode project in Examples/Showcase. Select the local package from the repository root.
- Verify tools and SDKs. Run the standalone probe on Apple silicon, then dump the actual manifest. Check every target floor and default localization.
- **Exit** when a separate client imports the product and a resource lookup succeeds. Covers A01.

## 1 · A usable email field

- Implement immutable options, inherited theme, sparse field overrides, a pure phase resolver and Adaptive layout. Bind a native editor, title, prompt, accessory, helper, validation and counter. Test precedence and explicit hide.
- Build a complete email recipe with live binding, clear, one-shot undo, focus bridge, disabled and read-only behavior. Inject time. Add a basic input and validation unit suite.
- **Exit** when tapping the shell, selecting text, keyboard editing, clearing, undoing and correcting an error work with one perimeter on phone and Mac. Covers A02–A04 and A07.

## 2 · Rules, edits and asynchronous work

- Build the edit pipeline, committed edit tracking and caret mapping. Add ordered rules, message IDs, custom closures, compiled regex, validation schedules, issue priority and a fake availability client.
- Add race tests for A → B → A, reset during validation, retries, disappearing fields and dependent values. Confirm no old result can change status, speech, haptics or submit state.
- **Exit** when Cases.json examples pass through real production rules and the fake clock advances without wall-time sleeps. Covers A04–A05.

## 3 · Presets and privacy

- Implement name, password and new-password modes, OTP/PIN, amounts, phone, URL, search and multiline via shared configuration. Add preset-specific keyboard traits under platform guards.
- Use one input for OTP. Differentiate raw and display amount values. Verify password toggling, inactive scenes, privacy flags, AutoFill and sensitive clipboard restrictions.
- **Exit** when every preset has a compiling one-binding client and its negative cases pass. Covers A02, A07, A08 and A12.

## 4 · Forms

- Introduce a scoped main-actor coordinator. Register stable IDs and deterministic order. Remove observers on teardown. Implement next, submit, pending, first invalid, retry, external errors, nested forms and reset.
- Cover conditional insertion/removal, disabled controls, reordered fields, duplicate IDs, double clicks and edits during submission. Use an eager demo stack and document lazy-container registration.
- **Exit** when only the latest eligible snapshot can submit once and first-invalid focus respects logical order. Covers A05–A06.

## 5 · Style and feedback system

- Compose a common shell from shapes, surfaces, slots and transitions. Add the seven named styles first, then all mapped remaining cases. Use the registry for preview, code generation and completeness assertions.
- Implement smooth, spring and no-motion policies. Separate focus from semantic state, honor Reduce Motion before resolving transitions, and inject a one-shot feedback sink.
- Include a client-defined style and custom leading/trailing views. Compare with the guide at standard and narrow widths. Test style changes while editing.
- **Exit** when all 37 styles × 2 appearances × 3 core states have a captured comparison, reduced motion removes displacement and the haptic counts match the event table. Covers A03 and A09.

## 6 · Platform behavior and localization

- Build each destination independently. Check native focus, remote, gaze, keyboard, compact watch editing, pointer and touch behaviors. Add precise platform guards instead of raising minimums.
- Test English, Bangla and Arabic while switching locale during edits, assistive focus, large text, increased contrast and reduced transparency.
- **Exit** when the build matrix and accessibility evidence identify what passed, what needs hardware and any defects. Covers A01 and A10.

## 7 · Showcase, documentation and release candidate

- Ship the ten recipes and a configurator that generates Swift from typed settings. Compile all 37 style examples, ten recipes, five validation and concurrency variations, six localization/appearance combinations, six custom slot/theme variants and four form variants. Make all 68 source examples distinct.
- Finish README, API reference, DocC tutorials, contribution and migration notes. Verify examples in a separate target with no internal access. Profile Release performance and verify deallocation.
- **Exit** when the verification matrix links A01–A12 to real evidence and the release report accurately states all remaining limitations. Do not release externally.

## Progress record

Use this structure for PROGRESS.md. Keep existing results when resuming work.

| Milestone | Status | Changed paths | Command and destination | Result or blocker | Next action |
| --- | --- | --- | --- | --- | --- |
| 0 | Pending | — | — | — | Inspect the repository |

Use Pending, In progress, Verified or Blocked. Mark a milestone verified only after its exit conditions pass. Record simulator, physical device and SDK-only checks separately.
