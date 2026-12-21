# CraftedTextField 2.0 · Project requirements

Build a native text-entry library that a SwiftUI developer can adopt with one binding. A single email field, a password form, an amount editor and an OTP flow must all share the same styling, validation and accessibility behavior. A developer should be able to replace the theme without rewriting input logic.

**Implementation brief for Claude or Codex**

Implement CraftedTextField as a native SwiftUI package using PROJECT_REQUIREMENTS.md. Read the repository and any supplied v2 sample first. Preserve its working public API and approved appearance. Follow the implementation plan in order, build a working vertical slice first, then complete the remaining milestones. Run the relevant tests after each change, maintain a progress log, and continue through documentation, sample app and verification. Report actual commands, results and any device checks still pending. Do not publish a release.

## 1. Scope and design authority

Ship one dependency-free Swift Package Manager library named `CraftedTextField`, a separate native example app, a preview gallery, automated tests, public DocC documentation and a README with working examples. Keep the app out of the library product. A host app owns its data, network requests, persistence, navigation and submission side effects.

**Preserve from v2.** Keep 37 field styles, Adaptive, Tile, Orbit, Rail, Split, Ticket and Brackets by name, whole-field focus, animated validation, OTP transitions, optional haptics, five-second undo after clear, first-invalid focus and Reduce Motion. Support built-in and custom regex, reusable rules, localized messages, English, Bangla and Arabic. Include live example configuration and generated Swift code. Keep the short preset names and the form-wide modifiers below.

**Design decisions for implementation.** The seven names above and the behaviors are established. The other 30 style names, detailed geometry, colors, timing values, extended API signatures and test budgets below are proposed defaults. The original v2 ZIP could not be inspected for exact matches. When supplied, compare its styles, examples and public signatures before coding. Retain existing names and appearance where they differ, map equivalent proposals, record the mapping and avoid duplicate styles. Accessibility, protection of sensitive values and the single-focus rule apply in every style. Without that ZIP, implement this specification in full.

Exclude analytics, networking, credentials storage, custom keyboards and remote dependencies. A client may inject an asynchronous rule. A successful local check never represents server verification.

## 2. Toolchain and deployment

Use Swift tools 6.0, Swift 6 language mode and strict concurrency. Support iOS and iPadOS 18.0, Mac Catalyst 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0 and visionOS 2.0. These align with [SwiftUI TextSelection](https://developer.apple.com/documentation/swiftui/textselection). The manifest uses [SupportedPlatform](https://developer.apple.com/documentation/packagedescription/supportedplatform). Never raise these floors just to use an optional effect.

```swift
// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "CraftedTextField",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v18),             // Also covers iPadOS
        .macCatalyst(.v18),
        .macOS(.v15),
        .tvOS(.v18),
        .watchOS(.v11),
        .visionOS(.v2)
    ],
    products: [
        .library(name: "CraftedTextField", targets: ["CraftedTextField"])
    ],
    targets: [
        .target(name: "CraftedTextField", resources: [.process("Resources")]),
        .testTarget(name: "CraftedTextFieldTests", dependencies: ["CraftedTextField"])
    ],
    swiftLanguageModes: [.v6]
)
```

| Destination | Required adaptation |
| --- | --- |
| iPhone and iPad | Native keyboard traits, content types, password suggestions, paste, rotation, split view, hardware Tab and Return. Supply a visible submit action for number pads. |
| Mac and Catalyst | Preserve selection, command shortcuts, contextual menus, undo, focus navigation and pointer feedback. Verify both runtimes. |
| tvOS | Preserve system focus and remote selection. Launch native editing. No small action that depends only on touch. |
| watchOS | Prefer the native input sheet. Stack title and message. Collapse decorative pieces and use an accessible single code editor if cells do not fit. |
| visionOS | Respect system focus, gaze, pinch, keyboard and comfortable target spacing. Retain a legible opaque surface when required. |

Use `#if os(...)` for missing symbols and `if #available` for newer APIs. [SensoryFeedback](https://developer.apple.com/documentation/swiftui/sensoryfeedback) requires visionOS 26 on that platform. Before that version use visual and accessible text feedback. The selection-binding initializer of `TextField` is unavailable on tvOS and watchOS. Use the basic `TextField` initializer there and let the system place the cursor. Guard individual feedback types, keyboard and content-type modifiers too. Optional system materials on newer OS versions must have plain solid fallbacks. A simulator build alone cannot establish how feedback feels.

## 3. Public experience

These snippets define the intended call sites. Compile them in a client target importing only SwiftUI and CraftedTextField. No singleton, compulsory environment object, manual form registration in ordinary forms or public dependency on UIKit or AppKit.

```swift
import SwiftUI
import CraftedTextField

struct ProfileFields: View {
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var code = ""
    @State private var amount = ""

    var body: some View {
        VStack(spacing: 20) {
            CraftedTextField.name(text: $name)
            CraftedTextField.email(text: $email)
                .craftedStyle(.orbit)
                .craftedValidation(.onChange)
                .craftedHaptics(.validation)
            CraftedTextField.password(text: $password)
            CraftedTextField.otp(text: $code, length: 6)
            CraftedTextField.amount(text: $amount, currency: "BDT")
        }
        .craftedMotion(.spring)
        .craftedHaptics(.automatic)
    }
}
```

```swift
CraftedForm {
    CraftedTextField.email(text: $email)
        .craftedID("email", order: 0)
        .craftedRequired()
    CraftedTextField.password(text: $password)
        .craftedID("password", order: 1)
        .craftedRequired()
    CraftedSubmitButton("Sign in") {
        await signIn()
    }
}
.craftedValidation(.onBlur)
.craftedMotion(.smooth)
.craftedHaptics(.validation)
```

Support `CraftedTextField("Reference", text: $reference, prompt: "AB-1234")`. The default initializer and every preset return a field that accepts the same generic customization surface. A plain field also works outside a form. Include overloads for localized resources and explicit verbatim strings. Demo wrappers may use MVVM. Pure input rules and appearance values do not require a view model.

| Preset | Default behavior |
| --- | --- |
| Generic / name | Single line, natural alignment. Name uses name content type and word capitalization where available. Allow international scripts and punctuation. |
| Email | Email content type and keyboard, no auto-capitalization or autocorrect, envelope, pragmatic format rule. Keep original case. |
| Password | Secure by default, existing-password content type, reveal toggle, hidden again on exit. Provide new-password mode with explicit rules. |
| OTP | Six decimal digits by default, configurable 4–8. One native input, one-time-code content type where supported and decorative cells. |
| Amount | Required ISO currency code, locale-aware Decimal conversion and formatting at rest. Keep the editable draft as a String. |
| Phone / URL / search | Phone pad, URL keyboard or search submit intent where available. Phone formatting opt-in. URL policy accepts HTTP or HTTPS with host. Search cancels stale callbacks. |
| Multiline | Vertical native TextField, default 2–5 lines, expands then scrolls. Return inserts a newline. Provide explicit Done. |

All presets are optional until `.craftedRequired()` is applied. Empty optional content skips format and asynchronous checks. A nonempty partial OTP is invalid when validation is due. Do not preselect sign-up password policy for sign-in.

## 4. Configuration contract

Resolve each property independently. Start with library defaults, apply preset values, inherited theme and form overrides, explicit local configuration, then local overrides. The modifier nearest the field wins for repeated SwiftUI environment values. Make override precedence testable. Distinguish inherit, set and explicitly hide. Disabled state, native safety and system accessibility preferences have the final say.

| Surface | Options and default |
| --- | --- |
| `.craftedStyle` / `.craftedTheme` | Default Adaptive with system appearance. Accept a built-in style or a custom decoration. Theme maps semantic colors, fonts, metrics, motion and symbols. |
| `.craftedConfiguration` | Pass a reusable value with sparse overrides. Unspecified fields inherit. No global mutable settings. |
| `.craftedTitle` / `.craftedPrompt` | Automatic, above, floating, inline or visually hidden title. Always retain an accessible name. Distinct prompt and optional required marker. |
| `.craftedHelper` / `.craftedMessage` | Optional helper, success, advisory or external error. Reserve one message line by default and grow for wrapping. |
| `.craftedSize` / `.craftedMetrics` | Compact, regular default, spacious. Override spacing, corner, stroke, fill, shadow, content insets and alignment. |
| `.craftedLeading` / `.craftedTrailing` | SF Symbol, text prefix/suffix, progress, button or generic ViewBuilder slot. Custom controls supply labels and hit targets. |
| `.craftedClear` / `.craftedUndo` | Never, while editing default, always when nonempty. Undo enabled for ordinary fields, 5 seconds by default. |
| `.craftedLimit` | Unlimited by default. Soft validation or a hard cap, selectable counter, grapheme-aware. Positive bounds only. |
| `.craftedRules` / `.craftedRequired` | Ordered rules added to preset checks. Offer an explicit replace mode. A required flag adds a check before other rule evaluation. |
| `.craftedValidation` | On blur default, on change, on submit or manual. Async debounce 350 ms after edits. Explicit validation always runs immediately. |
| `.craftedMotion` / `.craftedHaptics` | Smooth and off by default. Motion also supports spring and none. Haptics support validation and automatic. |
| `.craftedID` / `.craftedFocused` | Stable key and optional order. Bridge a host FocusState binding and equality value to the actual editor. |
| `.craftedReadOnly` / `.disabled` | False by default. Read-only permits safe selection and copy. Disabled prevents input, focus and actions. |
| `.craftedSensitive` / `.craftedReveal` | Sensitive opt-in for ordinary text. Enforce protection on OTP and passwords. Reveal is available only on password when allowed. |
| `.craftedOnEvent` / `.craftedStatus` | Opt-in transition notifications and status binding. Emit stable identifiers and states, never raw input in event metadata. |

Native host modifiers such as font, tint, disabled, locale, submitLabel and accessibilityIdentifier should keep working. Document any intentional precedence difference. Supply a theme editor in the sample. Add a typed `CraftedFieldStyle` extension point whose configuration carries phase, focus, size, layout direction, accessible traits and labeled slots. Keep the actual editable view stable across decorations. Supply redacted metadata in place of secret values.

## 5. Editing, validation and form behavior

### F01 · One native editor

Keep a single source of truth in `Binding<String>`. Preserve caret, selection, paste, dictation, hardware shortcuts, replacement, AutoFill, native undo and marked text. A programmatic update cancels obsolete work and refreshes the layout without firing a user edit or haptic. Compare before writing back. Never create an input loop.

Use `.textFieldStyle(.plain)` at the editor boundary where supported. Apply the border, focus halo, shadow and error treatment to one outer container. Do not draw an inner focus rectangle around the editable text. The entire unused surface transfers focus to the editor. Child buttons handle their own taps. Preserve system accessibility focus and platform-required focus cues. For macOS, use a narrowly scoped public native adapter only if the plain field still draws a second ring. Never remove focus indication globally.

### F02 · Processing and limits

For committed edits, capture selection, normalize only where opted in, apply an input policy, write one accepted value, increment the revision, then validate. Delay transformations while marked text is active. If SwiftUI cannot expose composition for the requested hard filter, use a small public platform adapter or defer enforcement to commit on that platform and document it.

Count Swift Characters. Soft limits show the count and error without dropping input. A hard limit accepts only the fitting prefix of the replacement, preserving untouched suffix and grapheme boundaries. Deleting is always possible. Paste and AutoFill use the same path as typing. Never truncate externally supplied data silently. Show a configuration error for impossible bounds. Disable destructive normalization on secrets.

### F03 · Rules and messages

Use a testable `CraftedRule` model. Supply required, minimum, maximum, exact and range length, email, digits, alphanumeric, phone, URL, numeric range, currency precision, equality, password criteria, regex, custom synchronous and cancellable asynchronous checks. Treat names as international text. Only the rule receives content. Return a stable rule ID, severity and localized message with arguments. Resolve language at display time.

1. Run the required check first. For ordinary input, whitespace alone is empty. For passwords test actual emptiness without trimming. If optional and empty, return neutral.
2. Evaluate in declaration order. Keep the first warning and continue. A first blocking failure stops further work. Skip asynchronous rules until local checks pass. Success requires every required check to finish.
3. Email is a practical syntax check with exactly one @, nonempty local portion and a domain with nonempty dot-separated labels. Reject whitespace and consecutive dots. Phone accepts an optional leading plus and 7–15 digits after explicitly allowed spacing, parentheses and dashes are removed. Neither establishes reachability.
4. Define digits as Unicode decimal digits unless ASCII is explicitly requested. Alphanumeric includes Unicode letters and decimal digits. Custom regex uses full-string matching by default with an explicit contains mode. Compile once per configuration. Treat invalid patterns as configuration issues, never a crash or silent success. Accept trusted developer patterns only, bound work, and avoid pathological patterns on the main actor.
5. When a dependency changes, invalidate confirmation and recheck touched dependents. Prevent validation cycles. External errors belong to a stable field ID and revision. Clear them on an accepted edit for that field or explicit host removal. They block submission until cleared.

```swift
CraftedTextField("Reference", text: $reference, prompt: "AB-1234")
    .craftedRequired()
    .craftedRules([
        .regex(#"[A-Z]{2}-[0-9]{4}"#, message: "Use AB-1234 format.")
    ])
    .craftedValidation(.onBlur)
    .craftedStyle(.rail)
```

### F04 · Timing and asynchronous safety

| Trigger | When to evaluate and present |
| --- | --- |
| Initial | Start neutral, including prefilled content. No error or success announcement. |
| On change | Run local checks for committed edits. Start remote checks after 350 ms of inactivity. |
| On blur | Validate a touched field on exit. After a shown failure, recheck edits so corrections remove stale errors. |
| On submit | Defer feedback until explicit submit, then recheck corrected fields. |
| Manual | Wait for explicit field validation or form submission. Reset erases status and pending work. |
| Pending | Delay the progress indicator 150 ms. Its appearance never shifts text. Do not show success while waiting. |

Use a per-field monotonically increasing generation and a cancellable Task. Capture the field ID, configuration revision, value revision and relevant dependency revision. Before any UI, haptic or accessibility update, compare them to the latest active scope. Reject late completion even for A → B → A. Cancel on changes, reset, deactivation, disappearance and disposal. Cancellation is silent. A thrown availability error becomes a localized, retryable blocking state by default. Do not install a network client in the package.

### F05 · Form semantics

`CraftedForm` creates a scope with a private coordinator. A standalone field needs none. Derive automatic order from the declared view hierarchy or accept explicit stable order for dynamic content. Keep identity stable when views move. Diagnose duplicate IDs deterministically. Nested forms are independent. Unregister removed fields and cancel pending work. Disabled and read-only controls are excluded from required input checks and focus traversal. Keep the demo's validated fields mounted. Lazy, off-screen validation needs a model-level descriptor or an eager container, which the guide must explain.

Return or Next advances in logical order on single-line editors. Done and the last Return request submission. Snapshot eligible fields, flush debounces, validate all and await the current generation. Coalesce duplicate taps. If any participating value or membership changes, invalidate the attempt and require fresh validation. Reveal every current blocking message and scroll to the first invalid field in declared order, then focus its native editor after layout. Support a host-provided scroll callback. On success invoke the async action once on the main actor. Keep values on failure. Provide `validate()`, `focusFirstInvalid()`, `resetValidation()` and an explicit reset-to-initial-values action. Never reset sensitive content into a previous secret.

### F06 · Clearing and undo

When permitted, clear changes the binding to empty once and keeps editing focus. Replace the helper with an accessible Undo action for up to five seconds unless an error needs priority, in which case place Undo on a separate line. Keep only the most recent ordinary value in memory for that field. Undo restores it once, restores a valid selection, cancels expiry and validates normally. Invalidate undo on any replacement, expiry, submit, reset, disappearance, loss of scene activity or sensitivity change. Use an injectable clock and release the snapshot promptly. Passwords, OTP, PIN and any `.craftedSensitive(true)` field must never create a component undo snapshot.

### F07 · Secure input

Use native secure entry while concealed. Reveal only on an explicit action with an accurate Show password or Hide password accessibility label. Keep focus and the binding through a toggle. Restore a valid selection when public APIs allow. Use the native insertion point otherwise. Re-conceal on blur, scene inactivity or disappearance. Suppress component copy, undo snapshots, debug values, raw accessibility labels, previews of actual secrets and persistence. Apply privacy redaction where available. Do not promise to prevent operating-system screenshots or native keyboard behavior. The host controls its own binding.

### F08 · OTP and PIN

Render one real focusable input with visual cells. The focused group owns one focus treatment. The next cell may have an accent baseline. Normalize Unicode decimal digits to ASCII, ignore separators, cap at the configured length and keep leading zeros. Paste `০১ ২৩-৪৫` into an empty six-digit field to produce `012345` in one update. Support selection replacement, hardware deletion and AutoFill. Use left-to-right order for the digits even inside an RTL layout. Use the field's accessible label and progress such as “4 of 6 digits”. Hide individual cells from assistive technology.

Fire completion once per new complete revision. Re-rendering or refocusing cannot fire it again. Filling a different code may fire again. Do not submit automatically by default. For masked PIN, conceal digits and disable reveal by default. If the cells do not fit, switch to one grouped native editor.

### F09 · Amounts and formatting

Keep the raw editing string until commit. Use Decimal with the configured locale and currency precision. Never round through Double. Accept draft states such as empty, a permitted sign or a trailing decimal separator without jumping the caret. Enforce a single separator, validate grouping on paste, normalize supported decimal digits, reject ambiguous punctuation, and show rather than silently round excess precision. Default to nonnegative amounts. Support custom minimum, maximum and fraction digits.

For `en_US` with BDT and a separate BDT prefix, editing `1234.5` yields the Decimal value 1234.5 and display `1,234.50` after a successful commit. Restore the raw draft on focus. Use the field's starting locale until the edit ends, then reformat on locale change. A malformed draft stays editable and never becomes zero. Currency symbols and grouping are presentation only.

## 6. Visual system

Use native system type styles, Dynamic Type and semantic colors. All dimensions are points at default content size. On iPhone, start at 16 pt screen margins and 20 pt between field groups. At 390 pt screen width the field spans 358 pt. Default vertical anatomy is title, 6 pt gap, shell, 6 pt gap, supporting row. Keep the accessible title even for hidden captions. Never double-render a title on floating or integrated styles.

| Metric | Compact | Regular | Spacious |
| --- | ---: | ---: | ---: |
| Minimum shell height | 44 | 56 | 64 |
| Horizontal padding | 12 | 16 | 20 |
| Vertical padding | 8 | 12 | 16 |
| Symbol size | 16 | 20 | 22 |
| Slot gap | 8 | 10 | 12 |
| Base radius | 10 | 14 | 18 |

Title uses subheadline medium, input and prompt use body, supporting text uses footnote, counter uses monospaced digits. Reserve 44 pt for a trailing interactive action on touch layouts. A 358 pt regular shell with 16 pt insets, 20 pt symbol, two 10 pt gaps and 44 pt action leaves 242 pt for the editor. Combine affordances or move supplemental actions below when constrained. Keep reveal and the value visible before ornamental icons. At accessibility sizes expand vertically, stack inline titles, move counters to their own line, and allow all errors to wrap. Use a comfortable native target when larger than 44 pt is needed.

### Palette

Use adaptive sRGB pairs. Evaluate contrast after compositing materials and custom tints. Aim for at least 4.5:1 for text and 3:1 for essential non-text indicators. Edge colors are for outlines only. Increase Contrast removes faint-only treatments and strengthens lines by 1 pt.

| Token | Light | Dark | Use |
| --- | --- | --- | --- |
| canvas | `#F5F7FC` | `#101421` | Screen behind fields |
| surface | `#FFFFFF` | `#1B2130` | Field and title cutout |
| well | `#EDF1F8` | `#252E41` | Filled wells and icon plates |
| ink | `#172138` | `#F4F6FC` | Value and primary title |
| secondary | `#516078` | `#B6C2D9` | Hint, prompt, counter |
| edge | `#75829A` | `#8492AC` | Resting edge and controls |
| accent | `#3F50CF` | `#A7B4FF` | Focus, caret and actions |
| violet | `#7040BB` | `#C7A8FF` | Secondary gradient stop |
| success | `#087253` | `#5ADBAE` | Valid or completed |
| warning | `#8B5005` | `#FFCA78` | Advisory, nonblocking |
| error | `#BC283E` | `#FF94A1` | Invalid, blocking |
| disabled | `#5B667C` | `#A3AECA` | Disabled content on well |

### States and priority

Keep interaction, content and validity separate. Disabled suppresses animation, action and validation display. Read-only retains a selectable, labeled value and a lock cue. For enabled fields resolve external error → local error → pending → warning → valid → neutral. Focus is an independent flag. An error while focused keeps the error edge, caret and whole-shell focus cue. A success icon never obscures a password eye.

| State | Edge and fill | Feedback |
| --- | --- | --- |
| Empty | 1 pt edge on surface | Title and prompt. Show helper where supplied. |
| Focused | 2 pt accent with 3 pt halo at 12% | Tint symbol and caret. Keep content stationary. |
| Filled | Neutral edge and ink value | Keep the caption visible and prompt hidden. |
| Checking | Accent edge, reserved progress slot | Localized checking text after delay. |
| Warning | Warning edge and triangle | Explain the advisory. Permit submission. |
| Invalid | 2 pt error edge and exclamation | Describe a correction. Never rely on color alone. |
| Valid | Success mark and optional 1.5 pt success edge | Show on actual validation, never for untouched optional input. |
| Protected | Disabled or read-only treatment on well | Keep value legible. No interactive clear or reveal. |

### Style catalog

IDs are lower camel case. The first seven names come from the approved discussion. All detailed treatments are implementation recommendations. A style sets decoration and label layout only. Every style supports all presets, states, both appearances, RTL and custom content. Use minimum heights where needed. Draw decorative changes inside reserved geometry to prevent text movement.

| Swift case | Radius | Shape and focus treatment |
| --- | ---: | --- |
| `.adaptive` | 14 | Rounded surface with a leading symbol. Tint the symbol and strengthen the perimeter on focus. |
| `.tile` | 14 | Group the symbol inside a 32 pt tonal rounded square. Fill the tile on focus. |
| `.orbit` | 18 | Circle the symbol with a broken 30 pt ring. Turn the gap by 40° once on focus. |
| `.rail` | 10 | Place a 4 pt stripe on the leading edge. Extend it from 45% to full height. |
| `.split` | 12 | Use a 48 pt tonal icon compartment with a full-height divider. Tint the compartment. |
| `.ticket` | 12 | Inset semicircles at both edges and a perforated divider after the symbol. Emphasize the divider. |
| `.brackets` | 4 | Draw four 12 pt open corner marks. Extend each arm to 18 pt. |
| `.outline` | 12 | Unfilled rectangle with one 1 pt stroke. Increase to 2 pt. |
| `.filled` | 12 | Tonal well with no resting stroke. Add an inset keyline on focus. |
| `.underline` | 0 | Transparent surface with a bottom rule. Expand the accent line from the leading edge. |
| `.floating` | 14 | Move the empty label up inside the shell on focus or content. Keep a 62 pt minimum. |
| `.notched` | 12 | Set a floating caption in a cutout on the top edge. Widen the cutout to the measured title. |
| `.capsule` | pill | Fully rounded ends with 20 pt horizontal insets. Highlight the perimeter. |
| `.plain` | 0 | Bare native text and caption. Use a 2 pt focus underline across the field. |
| `.square` | 0 | Crisp square outline. Draw a 3 pt bottom accent on focus. |
| `.soft` | 18 | Tinted surface with a diffuse focus halo and crisp foreground edge. |
| `.elevated` | 14 | Raised surface with a 2 pt shadow offset. Increase elevation to 4 pt. |
| `.inset` | 12 | Recessed well with top and leading shading. Lighten the well on focus. |
| `.doubleLine` | 10 | Two parallel rules outside the content along the bottom. Separate them by 3 pt on focus. |
| `.dashed` | 12 | Four-point dashes with 3 pt gaps on the perimeter. Resolve to a solid outline. |
| `.dotted` | 16 | Round 2 pt dots along the outline. Close the gaps on focus. |
| `.gradient` | 16 | Use a two-stop accent-to-violet perimeter. Shift the emphasis toward the leading corner. |
| `.material` | 18 | Use native thin material over a calm surface and a keyline. Use a solid surface for reduced transparency. |
| `.monochrome` | 8 | Use ink and surface tones for neutral and focus states. Thicken the edge and keep semantic icons. |
| `.pillIcon` | pill | Anchor a contrasting circular symbol disk inside the leading end. Enlarge the disk by 4%. |
| `.badge` | 14 | Place a small title badge just above the leading edge. Fill its background on focus. |
| `.banner` | 12 | Set the title on a separate tonal strip across the top. Deepen the strip on focus. |
| `.inline` | 10 | Reserve a measured leading title column up to 35% width. Stack when less than 140 pt remains for editing. |
| `.stacked` | 14 | Group a permanently visible caption and value within a 66 pt well. Highlight the caption. |
| `.ledger` | 6 | Use tabular figures and a double baseline below the value. Align numbers trailing. |
| `.terminal` | 8 | Use a monospaced value with a leading chevron. Intensify the chevron without blinking. |
| `.searchBar` | pill | Use a compact tonal capsule with a magnifier and reserved clear slot. Emphasize the lens. |
| `.cornerFold` | 8 | Fold the upper trailing corner into a 12 pt triangle. Tint the fold on focus. |
| `.ribbon` | 12 | Place a short horizontal accent tab across the top leading quarter. Grow to half width. |
| `.offset` | 10 | Offset a solid backing plate by 3 pt down and trailing. Bring it 2 pt closer on focus. |
| `.frame` | 6 | Use a thick tonal rectangular surround with an inset plain editing surface. Tint the surround. |
| `.spotlight` | 16 | Add a restrained radial wash behind the leading symbol and a solid focus keyline. |

## 7. Motion and haptics

Animate transitions with an explicit phase or event ID. Never animate the whole hierarchy on binding changes. Smooth uses ease-out for emphasis and ease-in-out for layout. Spring uses `.spring(response: 0.32, dampingFraction: 0.84)` for ornamental movement and scale only. Retain timed color and message transitions. Retarget from the current state on rapid changes. No infinite decorative loops or per-keystroke animation outside OTP.

| Event | Smooth duration | Effect |
| --- | ---: | --- |
| Focus / blur | 180 ms | Ease out. Interpolate the outside stroke and 3 pt halo. No layout shift. |
| Label | 180 ms | Move up by 9 pt and scale from 1 to 0.82 at the leading baseline. Float for focus or content. |
| Symbol | 160 ms | Scale 1 → 1.06 → 1. Orbit rotates its gap by 40° once. |
| Underline / rail | 200 ms | Grow along the logical axis. Reverse on blur. |
| Trailing action | 120 ms | Fade and scale 0.92 → 1 in a reserved slot. |
| Message / status | 180 ms | Crossfade with a 4 pt vertical move. Expand only for wrapped content. |
| Invalid submit | 260 ms | One horizontal sequence of 0, −4, +4, −2, +2, 0 pt. Only the first invalid field moves. |
| OTP commit | 150 ms | Scale the newly committed cell 0.96 → 1.04 → 1. One group change on paste. |
| Clear / undo | 140 ms | Crossfade the action. Never animate text or move the insertion point. |
| Completion | 220 ms | Draw the check once on a new success. Remain still thereafter. |

`.none` removes all custom transitions. [Reduce Motion](https://developer.apple.com/documentation/swiftui/environmentvalues/accessibilityreducemotion) overrides spring and smooth. Disable translation, scaling, rotation, shaking and line travel. Use immediate changes or an opacity transition no longer than 100 ms. Retain text, icons and focus. Reduce Transparency replaces material and blur with an opaque surface.

| Haptic policy | Allowed events |
| --- | --- |
| Off, default | None. |
| Validation | One success or failure for an explicit validation action or form submit. No per-field cascade. |
| Automatic | Validation events plus one subtle selection on explicit clear, undo and reveal, and one completion cue on OTP fill. |

No focus, typing, silent validation, passive re-render or programmatic feedback. Use an event token, consume at most one cue per gesture and deduplicate equivalent cues within 300 ms. A form owns submit feedback, including failure. Never play a cue for a stale result. Hardware, platform and system settings may suppress feedback. Preserve visible and spoken results. Offer an injectable feedback sink for tests.

## 8. Localization and accessibility

Use localized package resources with `Bundle.module`. Ship English, Bangla (bn) and Arabic (ar) with English fallback, plural-aware counts and overridable strings. Accept host resources without silently changing bundles. Set layout using leading and trailing. Mirror the rail, captions, action order and directional icons. Keep codes and email addresses readable with local bidirectional isolation. Honor runtime locale changes without losing focus, draft or validation state.

| Key | English | বাংলা | العربية |
| --- | --- | --- | --- |
| email.title | Email address | ইমেইল ঠিকানা | البريد الإلكتروني |
| email.invalid | Enter a valid email address. | সঠিক ইমেইল ঠিকানা লিখুন। | أدخل عنوان بريد إلكتروني صحيحًا. |
| action.clear | Clear text | লেখা মুছুন | مسح النص |
| action.undo | Undo | পূর্বাবস্থায় ফিরুন | تراجع |
| status.checking | Checking… | যাচাই করা হচ্ছে… | جارٍ التحقق… |

Keep one field label and separately accessible buttons. Expose required, disabled, read-only, invalid and progress state. Associate help and error with the editor. Announce new committed errors once on blur or submit. On submit announce the first failure and error count, with no overlapping announcements. Ensure VoiceOver never spells a concealed secret. Respect keyboard and switch navigation. Test increased contrast, reduced transparency, reduced motion, large text and long translations. Follow [Apple text field guidance](https://developer.apple.com/design/human-interface-guidelines/text-fields) and [FocusState](https://developer.apple.com/documentation/swiftui/focusstate).

## 9. Code structure and ownership

Keep one importable product. Organize by responsibility inside a single target first. Split a module only for a measured build, platform or reuse benefit. Use public access only for the intended API, internal for testable collaborators and private for implementation details. Prefer small value types for rules and configuration. No dependency container or base view model is required.

| Path | Responsibilities |
| --- | --- |
| `Sources/CraftedTextField/Public/` | CraftedTextField, preset factories, public modifiers, documented style and rule contracts. |
| `Configuration/` | Sparse overrides, immutable resolved configuration, environment keys, default theme, typography, measurements. |
| `Editing/` | Native editor, focus bridge, selection mapping, committed-edit policy, limits and secure controller. |
| `Rendering/` | Field shell, title, slots, status row, semantics, OTP cells, reusable shape primitives and style registry. |
| `Validation/` | Rule definitions, compiled regex, ordered runner, localized issues and generation checks. |
| `Formatting/` | Unicode digit normalization, currency parsing, edit/display conversion and optional formatting policy. |
| `Forms/` | CraftedForm, submit control, scope, ordered registrations and dependency invalidation. |
| `Feedback/` | Motion values, event consumption, haptics adapter and expiring undo buffer. |
| `Platform/` | Availability wrappers and the smallest possible native bridges for specific public API gaps. |
| `Resources/` and `CraftedTextField.docc/` | Catalog or localized .strings resources, API overview, tutorials and troubleshooting. |
| `Tests/CraftedTextFieldTests/` | Rule and formatting cases, fake clock, lifecycle, form and configuration tests. |
| `Examples/Showcase/` | Xcode example app with local package reference, gallery, code generation, app UI tests, fixtures and previews. |

Paths below Public through the documentation catalog are relative to the library target. Keep views and form coordination on the main actor. Use Sendable inputs and results for detached work. Inject clock, validation clients and feedback effects at narrow boundaries. Avoid global mutable caches, task retention of removed fields, unbounded regex caches and force unwraps. Do not pass SwiftUI views or non-Sendable bindings across actor boundaries.

**State flow.** A native edit dispatches an event. Editing policy produces one committed draft and selection. The rule runner emits a revision-tagged result. A pure resolver combines the latest result with focus, content, availability and theme. A stable shell renders it, and a separate event handler consumes one-shot effects. This keeps cursor movement independent of decoration updates.

### Performance targets

Keep regex construction, formatter setup and network activity out of body evaluation. Cache by configuration with bounded lifetime. Do not schedule validation on every render or broadcast every keystroke to all fields. Ordinary idle fields use no polling timers. Cancel debounce, undo and async tasks on removal. Offload demonstrably expensive checks. Avoid converting all views to AnyView for convenience.

On a named reference phone in Release, exercise 50 fields and 200 edits. Target a p95 below 4 ms for synchronous component edit work, excluding system drawing and asynchronous work. Measure with Instruments. Investigate visible dropped frames, main-thread stalls, growing task counts and retained field controllers after 20 push/pop cycles. Record the device, OS, build settings, methodology and actual result. Mark unmeasured results pending.

## 10. Showcase and developer documentation

The app must be runnable without accounts, remote services or secrets. Provide a searchable list of the 37 styles, an editor with live controls, a form lab and platform-specific previews. Changing appearance must keep the current text. Include light/dark/system, script and direction, size, motion, feedback, message state, prefix/suffix, limit, clear and undo controls.

Include at least ten labeled recipes covering profile, email, sign-in, registration and confirm password, OTP paste, BDT amounts, search, multiline notes, a custom regex reference and a fake asynchronous availability check. Demonstrate custom leading and trailing views and a custom style. Use deterministic local responses and a reproducible slow-first response scenario.

Generate compilable SwiftUI from the same typed configuration used by the preview. Include a copy action, visible feedback and a full-view option. Escape quotes, newlines, interpolation and backslashes. Generate variable names safely. Never embed live input or secure data. Compile a matrix of at least 68 distinct examples, including every built-in style, default presets, form cases, locale changes and modifiers. A sample count alone is insufficient if combinations are duplicates.

The README must cover a local package dependency, a remote dependency template with an explicitly marked URL placeholder until a repository exists, one-minute usage, supported platforms, default values, examples, customization precedence, validation timing, accessibility, limitations and troubleshooting. Include DocC for every public symbol with type-checked examples. Add a guide for writing a style and a rule, a design reference, migration notes from any supplied sample, changelog, contribution instructions and test instructions. Keep licensing an owner decision before distribution. Never invent a repository URL, tag, license or test result.

## 11. Delivery sequence and acceptance

1. Inspect the workspace, record existing APIs, install the manifest, local resources and buildable target. Establish baseline compilation and a separate importing client.
2. Deliver a native email field with the Adaptive shell, focus, local validation, clear, undo, accessibility and one end-to-end example. Test before expanding.
3. Implement the rule and edit pipelines, password, OTP, amounts, remaining presets and asynchronous cancellation. Include a fake clock and deterministic tests.
4. Implement form registration, submit and first-invalid focus. Add styles, custom rendering, motion and feedback without changing editing semantics.
5. Complete platform adaptations, all three languages, gallery, source generation, DocC, performance and release verification. Update a progress record after each milestone and continue while work remains.

| ID | Acceptance evidence |
| --- | --- |
| A01 | Package manifest declares all minimums. The library and importing app compile with Swift 6, no avoidable warnings or unguarded newer APIs. |
| A02 | A one-binding email field works without external setup. An example compiles for every public preset, modifier family and custom style. |
| A03 | All 37 styles are unique and selectable. Light and dark snapshots show no duplicate frame in neutral, focused or invalid states. |
| A04 | Mid-string paste, native shortcuts, marked text, decomposed characters and emoji preserve valid selection and graphemes. |
| A05 | Required, optional, built-in, custom regex, cross-field and async rules behave as specified. Stale A → B → A results have no effect. |
| A06 | Empty submission reveals all errors and focuses the first eligible field. Rapid double submission invokes one action. |
| A07 | Ordinary undo works before expiry, fails after expiry and cannot overwrite fresh input. No component snapshot exists for protected input. |
| A08 | OTP accepts localized digits, paste and deletion with one accessible control. Amount conversion preserves precision and invalid drafts. |
| A09 | Reduced motion removes displacement. Haptic sinks record the permitted events exactly once. Record separate hardware checks. |
| A10 | English, Bangla and Arabic work at runtime. VoiceOver, RTL, large type, keyboard navigation and compact layouts pass manual review. |
| A11 | The example client builds, 68 or more distinct generated snippets compile, published examples match public APIs and performance evidence is recorded. |
| A12 | No secrets appear in the clipboard generated by the demo, logs, fixtures, event payloads or snapshots. Report actual test results and unresolved limitations per destination. |

Run `swift package dump-package`, `swift build`, `swift test` and `swift build -c release` on a Mac. Discover actual scheme and destinations with `xcodebuild -list` and `xcodebuild -scheme CraftedTextField -showdestinations`. Build for each SDK and run the native UI scenarios on available runtimes. Use separate iPhone and iPad layouts despite the common iOS target. Verify Catalyst independently. Include a reproducible report mapping A01–A12 to tests, screenshots, manual evidence or explicit blockers. Passing an SDK check does not prove interactive behavior.

Deliver the source, sample, tests and documentation locally. Leave publishing, external uploads, signing changes and release tags to the owner.
