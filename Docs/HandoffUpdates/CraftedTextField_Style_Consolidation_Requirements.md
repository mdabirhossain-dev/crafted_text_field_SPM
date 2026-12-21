# CraftedTextField · Style consolidation requirements

**Implementation handoff · 21 December 2026 · Existing SwiftUI package**

## 1. Instruction for the project chat

Implement this change in the existing CraftedTextField repository. Review the current working tree, including uncommitted files, before editing. Keep the working form, validation and editing behavior. Implement the changes, run the checks, update the sample and documentation, and report what actually passed. Leave publishing, signing, tags and pushes to the owner.

**Target experience** — Show **16 style families** in Styles and Studio. A family opens a small set of variations. Keep every existing appearance accessible through those controls and through its Swift shorthand. A developer who wants a shrinking label, a two-way border and a custom color should be able to combine them on one field.

**Example journey** — Choose Trace → Split Trace, set Title to Shrink Up, then type a name. Two strokes meet at the far edge. The label rises on the first character and stays raised after focus moves away. Clearing the name drops the label even while editing. Copy Swift reproduces that exact combination.

| What changes | Before | Required outcome |
| --- | --- | --- |
| First choice in Styles and Studio | 37 live styles, or 47 with the staged motion work | 16 families, one card and one primary picker entry per family |
| Available designs | 37 v2 designs and 10 motion additions | All 47 as named configurations, reachable through the 16 families |
| Older spellings | 20 aliases from the original sample | Keep source lookup and stored-name migration. Zero extra cards |
| Rendering | Appearance decisions distributed across style checks | One resolved configuration per field, shared drawing and layout code |
| Input behavior | Native presets, bindings and rules | Preserved independently of decoration |

This replaces the flat-gallery count in the original requirements, including the presentation part of A03. It preserves visual coverage, all seven established v2 names, the remaining A01–A12 obligations, the original behavior tests and the platform floors. Keep the original handoff intact as history. Record this decision in the active design and migration guides.

### Start from the correct version

- The reviewed live checkout is `/Volumes/Common Files/Projects/Personal Projects/iOS/CraftedTextField`. It contains 37 v2 cases. The 47-case implementation was staged separately at `/Users/mah/Documents/ChatGPT/CraftedTextField/MotionStage`. Check the actual files in your workspace before choosing a starting point.
- If the live checkout still has 37 cases, use its current source as the base. If the staged version is available, port the motion behavior, sample flows and tests selectively. Do not overwrite the repository with the staged tree. If only the live project is available, sections 3–6 specify all ten additions.
- If the project already contains the staged changes, consolidate them in place. Preserve any later user changes and identify additional styles separately. Do not reapply an earlier patch.
- Read the current `Package.swift`, `README.md`, `Documentation/MIGRATION.md`, `Documentation/DESIGN.md`, `PROGRESS.md` and the original requirements, tokens and test plan under `Docs/Handoff`. The repository-relative paths below refer to that project.

## 2. Review findings

The comparison used the live v2 implementation and its 222 native images, the staged SwiftUI code and its 282 images, the v2 design requirements, and the compatibility tests. The earlier standalone prototype ZIP was unavailable during this review. The 20 historic spellings are verified against both source trees and the migration contract. Of the 222 shared images, **216 matched pixel for pixel**. All six differences concerned `.floating`. Preserve the live v2 focus trigger, readable title treatment and spacing as the default. Treat any revised floating typography or placement as an explicit visual change with before-and-after evidence.

All 1,081 pairs of staged styles were compared across six matching captures per pair. Each capture is a 390 × 164 macOS email field in light or dark appearance, empty, focused with content, or invalid. The figures below count pixels where any decoded sRGB channel differs by more than 8 out of 255, divided by all pixels across the six images. Shared whitespace reduces the percentages. Motion was disabled for the captures, so the numbers help identify candidates for review. The SwiftUI implementation and the interaction decide the grouping.

| Pair | Changed pixels | Decision |
| --- | ---: | --- |
| Trace and Corner Trace | 0.43% | Share a path. Choose one circuit or four simultaneous sections. |
| Rail and Corner Fold | 0.50% | Share the edge accent controls. Preserve different positions and shapes. |
| Trace and Split Trace | 0.66% | Preserve both routes and their meeting points. |
| Adaptive and Material | 0.72% | A plain background hides material differences. Keep material and its opaque fallback. |
| Floating and Slide Up | 1.24% | Share the caption layout. Preserve the difference between focusing and entering text. |
| Dashed and Dotted | 1.76% | Vary the stroke pattern and cap in the same border renderer. |
| Underline and Center Underline | 1.87% | Vary the line origin and resting track. |
| Double Line and Ledger | 2.15% | Reuse two lines. Keep Ledger’s trailing alignment and fixed gap. |
| Notched and Badge | 2.81% | Use one measured title placement with a different background. |
| Search Bar and Search Glow | 4.74% | Reuse the capsule and lens. Make glow a variation. |
| Slide Up and Shrink Up | 34.05% | The tonal fill changes many pixels. Both labels still follow the same content trigger. |

The staged renderer already shares the four trace routes, two newer underlines and moving caption logic. Reuse that work. The main sources of duplication are flat discovery, repeated layout decisions and parallel preview settings. Preserve subtle details when consolidating them.

## 3. Complete catalog

The first identifier in each row is the default when opening a family for the first time. Each identifier appears in exactly one row. The names in the middle column are the stable Swift and saved-configuration identifiers. The family titles are display labels and may be localized.

| Family | Identifiers in display order | Controls and behavior to preserve |
| --- | --- | --- |
| 01 · Standard | `adaptive`, `outline`, `filled`, `monochrome`, `square` | Default surface, transparent outline, tonal well, ink-only emphasis, or square corners with a bottom accent. Retain Adaptive’s legacy preset mapping. |
| 02 · Border | `dashed`, `dotted`, `gradient`, `frame` | Stroke pattern, gradient or thick tonal surround. Dashes and dots become solid on focus. A gradient here is already visible at rest. |
| 03 · Capsule | `capsule`, `pillIcon` | Rounded ends with a normal symbol or contrasting disk. Preserve the original insets and disk scale. |
| 04 · Icon | `tile`, `orbit` | A 32 pt square tile or 30 pt broken ring around the leading symbol. Tile fills on focus. Orbit turns once. |
| 05 · Edge accent | `rail`, `ribbon`, `cornerFold` | Leading stripe, top tab or folded trailing corner. Keep the physical shape and its logical edge in RTL. |
| 06 · Divided | `split`, `ticket` | A 48 pt compartment with a solid divider, or a perforated divider and two side cutouts. Collapse unused icon space when the slot is absent. |
| 07 · Brackets | `brackets` | Four open corners extend from 12 to 18 pt. They remain open even at full focus. |
| 08 · Underline | `underline`, `centerUnderline`, `splitUnderline`, `plain`, `doubleLine`, `ledger` | Single line with three origins, bare field, double line, or an aligned ledger. Plain keeps its absent resting line and hidden default symbol. |
| 09 · Floating label | `floating`, `slideUp`, `shrinkUp` | Choose the trigger and raised scale. Preserve the surface defaults independently. Use the same caption choices on a different border. |
| 10 · Edge label | `notched`, `badge` | Title in a measured break in the top edge, with a surface or tinted badge background. Reserve the top inset. |
| 11 · Fixed label | `stacked`, `inline`, `banner` | Permanent title inside the well, in a leading column, or in a top strip. Reflow when the editor would be too narrow. |
| 12 · Depth | `elevated`, `inset`, `offset` | Soft elevation, recessed shading, or a solid offset plate. Keep the distinct focus changes and trailing direction. |
| 13 · Surface | `soft`, `material`, `spotlight`, `focusSweep` | Diffuse tint, supported system material, radial highlight or moving tint. Respect Reduce Transparency. |
| 14 · Trace | `trace`, `splitTrace`, `gradientTrace`, `cornerTrace` | One perimeter geometry with independent route, color, radius and weight. Preserve all four routes. |
| 15 · Search | `searchBar`, `searchGlow` | Tonal search capsule with a standard or illuminated lens. Search behavior comes from the input preset. |
| 16 · Terminal | `terminal` | Monospaced input and a directional chevron. Keep this typographic choice distinct and avoid blinking effects. |

**Reduction rule.** A difference in radius, fill, symbol treatment, motion direction, stroke color or easing belongs in an existing family. Add a new family only when the layout or interaction cannot be expressed with those controls. Show no variation picker for a single-choice family. Brackets stays distinct from Corner Trace because a completed trace closes. Terminal changes the reading of the value itself. Neither needs a separate native editor.

## 4. Preserve the animated interactions

### 4.1 Moving labels

Use one label view derived from focus and the current string. For layout, a nonempty string means `!text.isEmpty` regardless of validation or trimming. Resolve a custom prompt and a title independently. For the two content-triggered modes, show the prompt while empty if supplied, otherwise the title. Show the title above the value, falling back to the prompt if needed. Suppress any duplicate native prompt. Keep an accessible name throughout.

| State | `.floating` | `.slideUp` | `.shrinkUp` |
| --- | --- | --- | --- |
| Empty and blurred | Resting title | Resting prompt | Resting prompt |
| Empty and focused | Raised at 82% | Resting prompt | Resting prompt |
| First character, paste or prefill | Raised at 82% | Raised at 100% | Raised at 82% |
| Nonempty after blur | Stays raised | Stays raised | Stays raised |
| Last character removed while focused | Remains raised until blur | Slides down immediately | Slides down and grows immediately |
| Undo restores content | Raised | Raised | Raised |

Keep the existing v2 Floating focus-or-content behavior. The two additional modes use 200 ms smooth movement. Slide Up defaults to a regular surface and 12 pt radius. Shrink Up defaults to a tonal well and 16 pt radius. A standalone `.craftedTitle(...)` changes only the caption. It must leave a selected trace, underline, radius and fill intact. Allow a 66 pt regular minimum for moving captions and grow as needed. Reserve space up front. Avoid a height jump, text collision or replay on every keystroke. On initial mount, resolve prefilled content before drawing the first frame.

### 4.2 Underlines

Use one geometry calculation for single lines. At progress `p` in the range 0 through 1, express the painted segments as fractions of width measured from the logical leading edge.

| Variation | Painted interval | Default behavior |
| --- | --- | --- |
| Underline | [0, p] | Transparent base and 1 pt track. Keep the v2 leading expansion over 200 ms. |
| Center Underline | [(1 − p)/2, (1 + p)/2] | Expand from center to both ends in 260 ms. Keep the transparent base and centered 18 pt rest marker. |
| Split Underline | [0, p/2] and [1 − p/2, 1] | Grow inward from both ends in 260 ms on a tonal well. Join without a pixel gap. |

Use a 3 pt default active stroke for the two new line modes. Reverse on blur. Keep validation visible through the resting track independently of focus. Plain shares the leading geometry. Double Line and Ledger reuse one two-line renderer, with a 1 → 3 pt focus gap for Double Line and a fixed 3 pt gap for Ledger. Preserve Ledger’s alignment and the app’s explicit alignment overrides.

### 4.3 Traveling borders

Inset the path by half the active stroke, clamp the corner radius to the available bounds and measure the actual rounded perimeter. Use a single animatable progress value. A full circuit must meet its start without a seam or a flashing end cap. Draw once on focus. Keep the completed stroke until blur. Retract over 260 ms, starting from current progress if interrupted. Retain a thin status track independently.

| Variation | Start and travel | Regular radius | Focus duration |
| --- | --- | ---: | ---: |
| Trace | Leading midpoint, via top, trailing and bottom, returning to the start | 14 pt | 520 ms |
| Split Trace | Leading midpoint, two equal strokes via top and bottom, meeting at the trailing midpoint | 20 pt | 520 ms |
| Gradient Trace | Bottom center, via leading edge and top, returning to bottom center with accent-to-violet paint | 24 pt | 520 ms |
| Corner Trace | Four edge midpoints simultaneously, each reaching the next midpoint around a corner | 8 pt | 320 ms |

The default active weight is three times the configured base stroke, normally 3 pt. Strengthen it by 1 pt for increased contrast. Mirror logical travel in RTL. Use the correct semantic color for an issue or success. Distinguish the static gradient from a progressive trace. Avoid an additional full focus halo that conceals the drawing action. Support square, rounded and capsule geometry, multiline height changes and repeated focus reversals.

### 4.4 Fill, search and supporting demos

- **Focus Sweep** uses a 10 pt default radius and a clipped 13% tint that travels from the leading edge across the field in 320 ms, then reverses on blur.
- **Search Glow** uses a tonal capsule with a 30 pt lens plate, a two-color focus edge, 6 pt glow and a single 12° lens turn over 160 ms. Preserve the clear slot. Keep the glow visible during expansion and the collapsed input out of focus traversal.
- **Expanding search** belongs in Showcase. Open the lens, focus the mounted editor, type “Dh”, show Dhaka and Dhanmondi, select a place, clear and cancel. Use local synthetic suggestions. Cancel must clear the query, remove keyboard focus and restore the launch button.
- **Code wave** is an opt-in `.craftedCodeWave()` effect on OTP and PIN cells. A complete valid revision tints each cell for 160 ms with a 45 ms stagger. Cancel obsolete waves on changes or reset. A completed length alone cannot indicate verified identity. Keep one accessible editor and existing masked-entry policy.
- Keep the password requirements meter, removable tags and growing notes in the sample app. Reuse the existing examples and rule settings. These interactions add no style cards or new input engines.

The two supplied visual references are [Search Animation Ideas](https://www.youtube.com/shorts/Er65xzfGM1E) and [Text Field Animation Ideas](https://www.youtube.com/shorts/1UC4tiJ4KEQ). The behaviors above define scope. The implementation can proceed offline.

## 5. SwiftUI implementation contract

### Use one resolver

1. **Map identifiers once.** In the package, resolve each `CraftedStyle` to an immutable set of defaults for shape and insets, surface, border, accent, symbol, title, alignment and focus effect. Keep this mapping exhaustive and deterministic. Use a small set of typed values. Share existing `CraftedMetrics`, `CraftedTitle`, palette, size and motion settings.
2. **Apply only explicit overrides.** Resolve the legacy preset mapping first where applicable. Apply the style’s defaults, inherited theme and sparse configuration, then field-level changes. Preserve current nearest-to-field precedence, explicit hides and custom style behavior. A caption change leaves the border alone. A custom radius overrides a named radius. A custom leading view replaces the built-in symbol. Safety, accessibility and available space take priority.
3. **Render the result.** Keep the native editor mounted with the same binding and identity. Share a single moving-caption layout, line renderer, rounded perimeter path, symbol slot and semantic status layer across variations. Keep specialized details like ticket perforations and open brackets small and independent. Updating only the picker while leaving independent implementations of equivalent geometry fails this requirement.
4. **Separate catalog data.** Store the 16 ordered families, variant IDs and search terms once in typed Showcase metadata. Reference package identifiers directly. Reuse the same selection in Styles, Studio, Motion and Copy Swift. Keep display strings, demo content and gallery navigation outside the library.

Avoid switches over all 47 identifiers in multiple views, replacement editors, style-based `.id(...)` on the input, independent validation per look, idle timers and per-keystroke decorative loops. During animation, interpolate only the changed properties. Keep custom decoration support through `CraftedFieldStyle`.

### Required client examples

These calls should compile from a separate importing target. They demonstrate three combinations without introducing combined style names.

```swift
import SwiftUI
import CraftedTextField

struct StyleComparison: View {
    @State private var name = ""
    @State private var city = ""
    @State private var team = ""

    var body: some View {
        VStack(spacing: 20) {
            CraftedTextField("Full name", text: $name)
                .craftedStyle(.splitTrace)
                .craftedTitle(.shrinkUp)
                .craftedMetrics(.init(radius: 18, stroke: 1.25))

            CraftedTextField("City", text: $city)
                .craftedStyle(.centerUnderline)
                .craftedTitle(.slideUp)

            CraftedTextField("Team", text: $team)
                .craftedStyle(.trace)
                .craftedTitle(.floating)
        }
        .craftedMotion(.smooth)
    }
}
```

### Compatibility and saved configurations

Keep `CraftedStyle` as the typed shorthand for named configurations. Retain all 37 v2 cases, their raw strings and order. If starting from v2, append the ten staged identifiers in this order — `slideUp`, `shrinkUp`, `centerUnderline`, `splitUnderline`, `trace`, `splitTrace`, `gradientTrace`, `cornerTrace`, `focusSweep`, `searchGlow`. Preserve the staged `CraftedTitle.slideUp` and `.shrinkUp` choices. Leave the wave disabled until `.craftedCodeWave()` is applied. Do not add the 16 family labels as new style cases.

The finished catalog has 47 enum identifiers and 16 primary choices. Keep `CraftedStyle.allCases` complete for enumeration, serialization tests and coverage. Derive each UI count from the appropriate collection. Adding enum cases can require changes to exhaustive switches in clients built against the 37-case API. Document the cases in migration notes and compile the updated clients.

Keep these mappings in both the static Swift aliases and the raw-string initializer. On save, write the current identifier. Unknown raw values continue to return `nil`. Where a host already restores saved selections, keep its unknown-value fallback and avoid overwriting an unrecognized saved choice.

| Earlier name | Current identifier | Earlier name | Current identifier |
| --- | --- | --- | --- |
| `native` | `plain` | `outlined` | `outline` |
| `underlined` | `underline` | `floatingOutline` | `notched` |
| `rounded` | `pillIcon` | `minimal` | `monochrome` |
| `glass` | `material` | `liquidGlass` | `spotlight` |
| `gradientBorder` | `ribbon` | `softInset` | `soft` |
| `doubleBorder` | `doubleLine` | `card` | `banner` |
| `compact` | `ledger` | `search` | `searchBar` |
| `boxed` | `offset` | `segmented` | `frame` |
| `animatedBorder` | `cornerFold` | `glow` | `badge` |
| `bottomHighlight` | `square` | `custom` | `terminal` |

In particular, the historic `.animatedBorder` alias already means `.cornerFold`. Preserve its meaning. Search for “animated border” should also suggest Trace. The old `.off` motion spelling still resolves to `.none`. Keep `FieldAppearance`, `.craftedFields`, the existing rule API and both preset calling conventions. Verify that legacy `email($email)` under Adaptive resolves to Notched while `email(text: $email)` retains the current Adaptive default.

## 6. Showcase experience

- **Styles** opens with 16 cards. Give each a live sample, its family name and a concise variation selector when needed. Use human-readable labels. Make identifiers available for developers. Preserve a card’s draft when changing its variation. Typing in one card must leave the other cards alone.
- **Search** indexes family names, all 47 identifiers, the 20 aliases and useful phrases such as “placeholder”, “from center” and “two strokes”. Return a family once. When a variant matches, show the exact match and let the user choose it directly. Preserve both choices if the same phrase describes two effects.
- **Studio** presents Family → Variation → Title, followed by the existing size, palette, motion, validation, slots and other controls. “Use” transfers the chosen variation to Studio without replacing the active Studio draft. Keep the title setting independent. Provide a way to return to the current style’s automatic title. Do not show controls that cannot affect the selected field.
- **Motion** is a focused demonstration of the same configurations. Compare the three label modes, three underline origins and four trace routes. Include search and the supporting demos in section 4.4. Reuse the existing Recipes screens where appropriate. Avoid a second complete gallery or parallel rendering code.
- **Copy Swift** emits the exact preset, variant, title, metrics, motion and explicit overrides currently shown. Omit inherited values when safe. Generate empty bindings and escaped source literals. No live input belongs in generated code, event payloads, logs or stored style selections.

## 7. Acceptance and delivery

| ID | Required evidence |
| --- | --- |
| C01 · Coverage | Assert 16 unique families. Flatten their IDs and require exactly 47 entries, 47 unique values and set equality with the target enum. Assert each family default belongs to it. Verify all 20 aliases, all raw-value round trips, the unknown case and the seven established v2 names. |
| C02 · Real consolidation | Review the resolver and shared rendering paths. Confirm that adding a new direction or caption variation requires configuration and tests without duplicating a field, focus handler or validation pipeline. |
| C03 · Captions | Exercise every row in section 4.1 using typing, deletion, clear, Undo, paste, prefill and an external binding update. Test distinct prompt/title, required markers, long translations and rapid changes. Verify no duplicate caption or placeholder. |
| C04 · Paths | Test progress 0, 0.25, 0.5, 0.75 and 1. Check logical origin, partial endpoints, joins, no seams, reversals, resizing and custom radii of 0, 14 and capsule size in both directions. A final screenshot alone cannot establish the route. |
| C05 · Editor identity | Select a range in a nonempty draft. Change appearance, label, locale and motion. Assert the same active native editor, selection, draft and edit-event count. Repeat during marked text composition. Keep secure entry and form submission intact. |
| C06 · Visual coverage | Review 47 × 2 appearances × 3 states = 282 reference renders, plus focused-empty and filled-blurred examples for moving labels. Review changed references against v2, especially Floating. Compare decoded appearance and interaction. File uniqueness alone is insufficient. |
| C07 · Accessibility | Test English, Bangla and Arabic, RTL, narrow widths, accessibility text sizes, Increase Contrast, Reduce Transparency and Reduce Motion. Stack captions when space is insufficient. Keep a single accessible editor, a descriptive name, semantic issue text and visible focus. |
| C08 · Motion and safety | With Reduce Motion or `.craftedMotion(.none)`, snap to the correct state without displacement, shaking or travel. Test disabled and read-only states, errors during focus, canceled validation, repeated code entry and no extra haptics. Protect password, OTP and PIN from clear history and generated examples. |
| C09 · Discovery | Search “splitTrace”, choose its result, set Shrink Up, type, blur, clear and copy Swift. Verify one Trace card, exact selection, retained value on blur and matching generated code. Repeat with “floatingOutline” and verify Edge Label → Notched. Verify search opening, selection and cancellation. |
| C10 · Build and regression | Compile all 47 configurations and maintain at least the staged 85 distinct importing examples, including mixed effects. Run the existing 34 handoff vectors, native host checks, motion tests, form tests, UI flows and DocC. Report pass, failure or blocker separately for each destination. |

### Execution order

1. Capture the starting version, existing client signatures and current tests. Add the mapping and compatibility tests before reorganizing the gallery.
2. Implement shared resolution and prove one complete combination with Split Trace and Shrink Up. Verify preservation of selection and validation. Migrate the remaining configurations in small groups.
3. Update Showcase, generated source and automated coverage. Refresh native reference images and add a motion recording or deterministic intermediate frames. Keep all examples local and synthetic.
4. Run Debug, Release and tests with Swift 6. Retain iOS and iPadOS 18, Catalyst 18, macOS 15, tvOS 18, watchOS 11 and visionOS 2. Use no external runtime dependencies. Follow the existing performance test with 50 fields, 200 edits and 20 navigation cycles. Record a reference-phone p95 below 4 ms only when measured.
5. Update active design tokens and comparisons, README, DocC, migration notes, changelog, contribution guidance, verification and progress. Report the 16-family map, any intentional visual changes and the exact remaining device checks. Keep archived handoff files unchanged.

### Where to work

| Area | Repository locations |
| --- | --- |
| Catalog, defaults and typed configuration | `Sources/CraftedTextField/Configuration/Theme.swift`, `Configuration/Configuration.swift`, `Public/Modifiers.swift` |
| Geometry, state and focus | `Rendering/Chrome.swift`, `Rendering/FieldLayout.swift`, `Rendering/FieldMotion.swift`, `Editing/FieldView.swift`, `Editing/NativeEditor.swift` under the library target |
| Sample and copied source | `Examples/Showcase/Showcase/` including `ShowcaseApp.swift`, `MotionGallery.swift`, `SourceGenerator.swift` and `Recipes.swift`. Include new files in the app target. |
| Contracts and evidence | `Examples/ClientContracts.swift`, `Tests/CraftedTextFieldTests/`, `Examples/Showcase/ShowcaseUITests/`, `Scripts/`, `Documentation/` |

Use the commands in `CONTRIBUTING.md`. At minimum run the following from the package root on a Mac with Xcode. Resolve actual simulator destinations before launching UI tests. Record compiler success separately from runtime, accessibility, haptics and hardware results.

```sh
swift package dump-package
swift build -Xswiftc -warnings-as-errors
swift test -Xswiftc -warnings-as-errors
swift build -c release -Xswiftc -warnings-as-errors
bash Scripts/check-sdks.sh
bash Scripts/check-client.sh
bash Scripts/check-examples.sh
bash Scripts/check-docs.sh
bash Scripts/host-check.sh
bash Scripts/capture.sh
swift format lint --recursive Sources Tests Examples Scripts
```

**Done means** a developer can find any previous appearance in 16 choices, combine a label and a focus animation, copy compiling Swift and keep the original field’s editing behavior. Show the completed implementation and its verification results. State any missing evidence explicitly.
