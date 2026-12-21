# Changelog

## Unreleased · Phone crash and interaction polish

- Prevent formatted phone text from binding stale SwiftUI selection indices; commit text and caret atomically in the UIKit phone editor, and add pure national editing policy and typed/paste/clear regressions.
- Add three real PIN dot sizes and asterisk masks, preserve system masking for native fallback; require independent marker tint with theme error color default.
- Render floating combo results as an anchored overlay with measured content height and bounded scrolling. Add nested-card elevation helper and watchOS inline fallback for native Menu.
- Add an interactive phone and dropdown recipe and Showcase mask controls.

## Unreleased · Field interaction refinements

- Add leading flag and country-code selection with a searchable attached country panel and national digit formatting. Preserve explicit fixed-prefix fields and allow host-owned metadata.
- Add configurable completion motion presets, adjustable duration/stagger and automatic matching to field styles.
- Move combo and search actions beyond clear; add native menu, floating and inline combo presentations; independently theme clear affordances.
- Remove the resting Center Underline capsule; preserve the baseline and validation tint.
- Add Phone Number to the Showcase catalog and expose the interaction options.
- Final verification covered by the phone crash and interaction polish update.

## Unreleased · Component-specific style expansion

- Extend OTP/PIN to 27 independent segment treatments, including all four Trace paths, grouped, badge, ticket, rail, inset and focus sweep; retain masked PIN and the single native editor.
- Add 11 secure-field reveal/control layouts, 11 search action layouts, 12 chip appearances, 8 autocomplete suggestion layouts and 8 rich-text toolbar layouts. Keep shared theme, shell and motion composition independent.
- Expose all 536 demos by input category and style family, with independently interactive previews, matching shell names, style search and Studio transfer for code, search and secure inputs.
- Expand source generation, configuration merge/privacy coverage and simulator regression scenarios.

## Advanced inputs and complete category gallery

- Add token/chip, attributed rich text, combo/autocomplete and search components using the shared shell.
- Add eight independent code segment treatments for OTP and PIN; keep the single native editor and masked PIN.
- Replace hidden gallery variation pickers with nine category pages, each with all 48 shell styles in 16 families. Also display all chip and segment styles separately, including all four Trace variants.
- Add segment and length controls to Studio and generated Swift, with per-card reset and independent preview state.
- Add importing client examples, package regression tests and the native gallery-host smoke test.

## Earlier · Rail and Floating Edge

- Inset the Rail accent from its keyline and corners, capping focus growth at 72% of field height.
- Add `.floatingEdge` as a built-in style and independent title modifier. The caption slides and scales from the native editor row to the top border on focus or content, without remounting the editor or moving adjacent controls.
- Extend Showcase, previews, native reference states and regression tests; preserve every earlier style and alias.

## Earlier · Style consolidation and motion

- Retain all 37 v2 designs and append 10 named motion designs. Organize the 47 cases into 16 typed Showcase families, with alias-aware search.
- Resolve style appearance once through typed defaults and sparse overrides. Combine independent title and motion settings, shared underlines and traced paths, focus sweep and search glow.
- Restore the original Floating treatment exactly. Add explicit-validation shake, opt-in code wave tied to the validated revision, expandable search and supporting motion examples.
- Extend Studio and Copy Swift with family/variation, independent title and radius/stroke settings. Include 87 compiled client examples and 294 native reference renders plus intermediate geometry.
- Guard native text selection when a draft is cleared, replaced or reset. Keep the gallery search discoverable on iPhone and request focus from the mounted search editor on expansion.
- Preserve legacy case names, raw-value migrations and deployment floors. See [verification](Documentation/VERIFICATION.md) for current evidence.

## Earlier · 2.0 implementation

- Added a dependency-free Swift 6 library, explicit platform floors, bundled English, Bangla and Arabic strings, and the local Showcase project.
- Implemented the single-editor shell, 37 styles, theme and slot APIs, adaptive type, right-to-left support, configurable motion and feedback.
- Added sign-in, registration, confirmation, username, contact, search, code, PIN, amount and multiline presets. Added native selection handling, Character limits and privacy-aware expiring clear undo.
- Added ordered local and asynchronous rules, per-field cancellation, delayed progress, dependent checks, server errors tied to the field revision, form membership and first-error focus.
- Preserved sample rule calls, legacy style identifiers and motion settings. See [migration](Documentation/MIGRATION.md) for the visual changes and example app separation.
- Added the visual comparison set, example generator, DocC catalog, integration harness, Release benchmark and [verification report](Documentation/VERIFICATION.md).

This snapshot has no distribution tag, signing changes or selected license.
