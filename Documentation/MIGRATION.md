# Moving from the sample

The starter repository at `25bfb50` contains a Swift 6.4 manifest, a “Hello, world!” function and an empty test. The package replaces that scaffold with the handoff's Swift tools 6.0 manifest, Swift 6 language mode, explicit platform minimums and processed resources. The later toolchain's ApproachableConcurrency feature flag is omitted so Swift 6.0 can load the manifest. The library has explicit actor isolation and no third-party dependencies.

## Upgrading a client

The earlier CraftedTextField 2.0 sample uses a binding as its first argument. Keep those calls to retain the original caption defaults and adaptive preset selection. An unlabeled email field selects Notched under Adaptive. The new `email(text:)` uses the guide's Adaptive shell.

| Existing use | New integration |
| --- | --- |
| `email($email)`, `name($name)`, `username($name)` | Use the `text:` calls with `.craftedRequired()` when presence matters. New name fields allow single-character names. |
| `password($password)` | Use `newPassword(text:)` for registration. Use `password(text:)` for sign-in so an existing credential can pass through unchanged. |
| `confirm($copy, matching: original)` | Use `confirm(text:matching:)` and supply the current source string. |
| `notes($note, limit: 120)` | Use `multiline(text:)` followed by `.craftedLimit(120, mode: .soft)`. |
| `otp`, `phone`, `amount`, `search` | The original labels still compile. The new amount policy allows zero, uses local separators and infers minor units. Specify a positive minimum for payments that exclude zero. |
| `FieldRule.error(for:)` | Retained for legacy model checks with the original English feedback. New fields use ordered localized CraftedRule values. |
| `CraftedForm("Continue") { … } onValid: { … }` | Still supported. For asynchronous submission put one CraftedSubmitButton inside a CraftedForm. |
| `FieldAppearance` and `.craftedFields` | Retained. Use the theme, sparse configuration and field modifiers for independent inheritance. |
| `SampleForm()` from the sample source | Example screens live in Examples. Use FormLab or copy a recipe into the app target. The library product excludes sample UI. |

Short calls with an explicit legacy rule default to required except for search and the unvalidated generic field. The labeled factories default to optional. Set the policy explicitly when adapting a form. Programmatic writes refresh content without firing user actions. Password, OTP and PIN fields never offer component undo.

## Style identifiers

The handoff specifies seven established names and 30 proposed treatments. The old sample reused visual treatments for several names. The first implementation kept 37 selectable cases and made the proposed geometry distinct. The consolidation retains those cases in order, appends ten motion cases, and recognizes previous spellings both as static aliases and as input to `CraftedStyle(rawValue:)`. Stored output uses the current identifier. Update exhaustive switches to the current cases. The ten appended cases in order are `slideUp`, `shrinkUp`, `centerUnderline`, `splitUnderline`, `trace`, `splitTrace`, `gradientTrace`, `cornerTrace`, `focusSweep`, `searchGlow`. The subsequent Rail/Floating Edge update appends `floatingEdge` as the 48th case; no prior case or alias changes. Showcase displays 16 families without changing the serialized identifiers. Unknown stored names continue to return nil. The `.animatedBorder` alias still maps to Corner Fold; searching that phrase in Showcase additionally suggests Trace. Aliases are source conveniences and some decorations look different. For example, the former custom case maps to Terminal. Use `craftedFieldStyle` for your own view.

The unchanged identifiers are adaptive, tile, orbit, rail, split, ticket, brackets, filled, floating, capsule, elevated, inset, dashed, dotted, gradient, inline and stacked.

| Previous identifier | Current case |
| --- | --- |
| `.native` | `.plain` |
| `.outlined` | `.outline` |
| `.underlined` | `.underline` |
| `.floatingOutline` | `.notched` |
| `.rounded` | `.pillIcon` |
| `.minimal` | `.monochrome` |
| `.glass` | `.material` |
| `.liquidGlass` | `.spotlight` |
| `.gradientBorder` | `.ribbon` |
| `.softInset` | `.soft` |
| `.doubleBorder` | `.doubleLine` |
| `.card` | `.banner` |
| `.compact` | `.ledger` |
| `.search` | `.searchBar` |
| `.boxed` | `.offset` |
| `.segmented` | `.frame` |
| `.animatedBorder` | `.cornerFold` |
| `.glow` | `.badge` |
| `.bottomHighlight` | `.square` |
| `.custom` | `.terminal` |

The original motion value `.off` maps to `.none`, including when reading a saved raw value. ValidationTrigger adds manual mode. Haptic policy names are unchanged. Account for the new case in switches.

Review the [actual native comparisons](DESIGN.md) at the supported widths. The source of truth for current public signatures is the [DocC catalog](../Sources/CraftedTextField/CraftedTextField.docc/CraftedTextField.md) with the compiled [client contract](../Examples/ClientContracts.swift).

Title adds `.slideUp` and `.shrinkUp`. Both are content-triggered and independent of the shell. `.craftedTitle(.automatic)` restores the selected style default. `.craftedCodeWave()` is opt-in. Existing Floating focus-or-content visuals are preserved. The additional `.floatingEdge` title follows focus or content like Floating, but settles on the top border like Notched; the `.floatingOutline` alias remains Notched. The only intentionally changed reference pixels from the preceding consolidation are those of Rail.
