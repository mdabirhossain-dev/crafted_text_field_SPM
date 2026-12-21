# Native design reference

[Guide](../Docs/Handoff/VISUAL_GUIDE.html) · [Field anatomy](../Docs/Handoff/Reference/FieldAnatomy.png) · [Archived tokens](../Docs/Handoff/Reference/DesignTokens.json) · [Active tokens](DesignTokens.json) · [Migration](MIGRATION.md)

A field has one editing row. The caption and support row sit 6 pt away. At 390 pt wide the reference view gives the shell 358 pt, including the margins inside the field. Layout reserves an action slot to keep validation changes from moving text. The status icon moves to the supporting row if a higher-priority button occupies the slot. The measured height can expand with larger fonts, native interaction targets or wrapping.

| Size | Minimum height | Horizontal inset | Vertical inset | Symbol | Gap | Default radius |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Compact | 44 | 12 | 8 | 16 | 8 | 10 |
| Regular | 56 | 16 | 12 | 20 | 10 | 14 |
| Spacious | 64 | 20 | 16 | 22 | 12 | 18 |

Use the size values as a starting point. The shell can supply a style radius, custom metrics, a reserved title area or a pill shape. At compact widths inline captions stack, icons yield space, and OTP returns to one native input when its cells would crowd out the control. Terminal uses monospaced text. Only the shell draws an application focus treatment. TV and Watch keep platform-required focus UI.

The [palette](../Sources/CraftedTextField/Configuration/Theme.swift) applies the token pairs in sRGB. Focus uses #3F50CF on light and #A7B4FF on dark. Errors use #BC283E and #FF94A1 with an icon and localized guidance. A theme can replace both palettes, text styles, symbols and messages. Check contrast after compositing any material or custom color. Test increased contrast and reduced transparency separately.

## Motion and feedback

Smooth uses short timed transitions. Spring uses response 0.32 and damping fraction 0.84 on ornaments. A deliberate invalid validation or the first invalid field in a failed form submission can move up to 4 pt over 260 ms. Typing, asynchronous checking, warnings and passive validation do not shake. A code entry animates one cell over 150 ms. None and Reduce Motion suppress custom movement. The feedback sink can record events without generating device haptics. The default is off. Eligible repeated cues share a 300 ms suppression window per source.

Rail uses a centered 4 pt rounded stripe with at least 2 pt of clearance from the keyline and at least 8 pt at each end. It grows from 45% to at most 72% of the shell height (further constrained by corners and stroke), mirroring in RTL. Floating Edge uses one caption over the editor: it lifts and scales to 0.82 on focus or content, settles across the top keyline with a matching background, and returns inside only when empty and blurred. Top caption space is reserved throughout the transition. Unsupported shells fall back to inside-floating; large or long captions use the above-caption layout.

## Captured views

The [capture script](../Scripts/Capture.swift) mounts an importing SwiftUI view in a macOS window. Each row shows empty, focused and invalid email fields in light and dark appearance, using synthetic content, fixed width and disabled motion. The [304 individual PNG files](Snapshots) use the pattern `appearance-style-state.png`. They use native macOS metrics. Sixteen additional renders cover focused-empty and filled-blurred states for each moving caption in both appearances. For interactive transitions use Motion and Studio in Showcase. The five sheets use the same scale so the outer edges, caption alignment and reserved slots can be compared directly.

### Adaptive through Underline

![Adaptive, Tile, Orbit, Rail, Split, Ticket, Brackets, Outline, Filled and Underline](Compare-1.png)

### Floating through Dashed

![Floating, Notched, Capsule, Plain, Square, Soft, Elevated, Inset, Double Line and Dashed](Compare-2.png)

### Dotted through Ledger

![Dotted, Gradient, Material, Monochrome, Pill Icon, Badge, Banner, Inline, Stacked and Ledger](Compare-3.png)

### Terminal through Center Underline

![Terminal, Search Bar, Corner Fold, Ribbon, Offset, Frame, Spotlight, Slide Up, Shrink Up and Center Underline](Compare-4.png)

### Split Underline through Floating Edge

![Split underline, four traces, Focus Sweep, Search Glow, Floating Edge](Compare-5.png)

### Intermediate geometry

These sheets use the actual path shapes at five deterministic progress values (color is uniform to make travel geometry legible). They demonstrate mirrored leading/center/split lines and all four perimeter routes. Search Glow and Gradient Trace retain their actual gradient paints in the native reference renders.

![Logical left-to-right motion geometry](Motion-LTR.png)

![Logical right-to-left motion geometry](Motion-RTL.png)

To reproduce the sheets, run `swift build` followed by `bash Scripts/capture.sh` on a Mac with access to a window session. Read [verification](VERIFICATION.md) for device review status.


## Style families

The first variant is the family default. Showcase metadata lives in SourceGenerator.swift. No family labels are public style identifiers.

| Family | Variations |
| --- | --- |
| Standard | adaptive, outline, filled, monochrome, square |
| Border | dashed, dotted, gradient, frame |
| Capsule | capsule, pillIcon |
| Icon | tile, orbit |
| Edge accent | rail, ribbon, cornerFold |
| Divided | split, ticket |
| Brackets | brackets |
| Underline | underline, centerUnderline, splitUnderline, plain, doubleLine, ledger |
| Floating label | floating, slideUp, shrinkUp |
| Edge label | notched, badge, floatingEdge |
| Fixed label | stacked, inline, banner |
| Depth | elevated, inset, offset |
| Surface | soft, material, spotlight, focusSweep |
| Trace | trace, splitTrace, gradientTrace, cornerTrace |
| Search | searchBar, searchGlow |
| Terminal | terminal |

All style defaults are mapped exhaustively in StyleDefaults.swift. ResolvedAppearance applies sparse metrics, explicit title, custom style, space and accessibility overrides. Chrome draws typed surfaces, borders, accents and symbols, with shared perimeter and underline geometry. FieldLayout and NativeEditor consume the same resolved properties. The legacy Adaptive rule mapping precedes resolution. The layout conservatively switches lengthy moving/inline/edge captions to an above caption rather than truncating them.

The preceding 47-style consolidation matched all 222 shared original v2 images after decoding into sRGB. This update compares its 294 captures with the previous version: 288 match exactly; only the six Rail images intentionally differ. Ten new Floating Edge captures cover both appearances and all five states. Existing Floating and Notched remain pixel-identical.

The [consolidation requirements](../Docs/HandoffUpdates/CraftedTextField_Style_Consolidation_Requirements.md) supersede flat-gallery presentation only. The original archived guide remains unchanged.
