# CraftedTextField

A Swift 6 SwiftUI library with one binding per field, 48 named decorations in 16 Showcase families, local and asynchronous validation, and scoped forms. There are no runtime dependencies or network services.

![First ten native designs in light and dark appearance](Documentation/Compare-1.png)

## Open the package

Open **Package.swift** in Xcode. To try it in an existing app, choose **Add Package Dependencies → Add Local**, select the extracted CraftedTextField folder and link its library product. For the interactive sample, open **Examples/Showcase/Showcase.xcodeproj** and select the **Showcase** scheme. The project resolves the package two levels above the project directory. Keep the folder structure intact.

For another package, include the local declaration in its dependencies and the product in the importing target.

```swift
.package(path: "../CraftedTextField")
// Target dependency
.product(name: "CraftedTextField", package: "CraftedTextField")
```

For remote installation, replace both placeholders below after the owner publishes a repository and selects a compatible version. This checkout has no release URL or tag.

```swift
.package(url: "<REPOSITORY_URL>", from: "<RELEASE_VERSION>")
```

## One minute to a form

```swift
import SwiftUI
import CraftedTextField

struct ContactEditor: View {
    @State private var email = ""
    @State private var password = ""
    let authenticate: @MainActor (String, String) async -> Void

    var body: some View {
        CraftedForm {
            CraftedTextField.email(text: $email)
                .craftedRequired()
                .craftedID("email", order: 0)
                .craftedStyle(.orbit)
                .craftedHelper("Use your account address.")
            CraftedTextField.password(text: $password)
                .craftedRequired()
                .craftedID("password", order: 1)
            CraftedSubmitButton("Continue") {
                await authenticate(email, password)
            }
        }
        .craftedValidation(.onBlur)
        .craftedHaptics(.validation)
        .padding(16)
    }
}
```

For a standalone editor, use just `CraftedTextField.email(text: $email)`. The host owns storage, submission, persistence, application-specific messages and network access.

## Minimum systems

| Platform | Minimum | Behavior |
| --- | --- | --- |
| iOS and iPadOS | 18.0 | Keyboard and content traits, native selection, visible Done on number pads |
| Mac Catalyst | 18.0 | Separate macabi build with UIKit traits |
| macOS | 15.0 | Native field editor, selection, shortcuts and hover |
| tvOS | 18.0 | System focus and basic entry, no selection initializer |
| watchOS | 11.0 | Compact stacked captions and single code editor |
| visionOS | 2.0 | Larger action targets, visual feedback before visionOS 26 |

Use Swift tools 6.0 or later with Swift 6 language mode. The library targets every platform in the table. The separate Showcase app targets iPhone, iPad, Mac, Catalyst and Vision. The cross-platform gallery and client previews cover TV and Watch.

## Presets

| Call | Behavior |
| --- | --- |
| `CraftedTextField("Label", text: $value, prompt: "Example")` | Generic, with localized and verbatim overloads |
| `.name(text:)`, `.email(text:)` | Unrestricted names and pragmatic email syntax |
| `.password(text:)`, `.newPassword(text:rules:)`, `.confirm(text:matching:)` | Sign-in, registration and dependent confirmation |
| `.otp(text:length:onComplete:)`, `.pin(text:length:onComplete:)` | One native input, 4–8 digits, default 6 or 4, respectively |
| `.amount(text:currency:minimum:maximum:fractionDigits:)` | Raw string while editing and localized Decimal at rest |
| `.phone(text:prefix:digits:)`, `.url(text:)` | Formatted international numbers or local digits and optional prefix, HTTP(S) with a host |
| `.search(text:onSearch:)`, `.multiline(text:lines:)`, `.username(text:check:)` | Debounced lookup, 2–5 lines by default and local username syntax with an optional service |

Text-labeled presets are optional until required. See [migration notes](Documentation/MIGRATION.md) for older unlabeled calls.

## Defaults and customization

| Area | Default | Change it with |
| --- | --- | --- |
| Appearance | Adaptive, regular, 56 pt minimum, 14 pt corners | `craftedStyle`, `craftedSize`, `craftedMetrics`, `craftedTheme`, `craftedFieldStyle` |
| Captions | Automatic title, prompt, one reserved message line | `craftedTitle`, `craftedPrompt`, `craftedHelper`, `craftedMessage` |
| Slots | Preset symbol, standard actions | `craftedLeading`, `craftedTrailing` with a string or ViewBuilder |
| Editing | Editable, unlimited, clear while editing, up to five seconds of undo | `craftedLimit`, `craftedClear`, `craftedUndo`, `craftedReadOnly` |
| Privacy | Passwords and codes protected automatically | `craftedSensitive`, `craftedReveal`, native `disabled` |
| Rules | Optional, on blur, ordered, first blocking issue | `craftedRequired`, `craftedRules`, `craftedValidation` |
| Coordination | Declared order, automatic IDs | `craftedID`, `craftedFocused`, `craftedControl`, `craftedStatus`, `craftedOnEvent` |
| Motion | Smooth, haptics off | `craftedMotion`, `craftedHaptics`, `craftedFeedbackSink` |

Start with preset defaults, apply a theme to the parent and use sparse configuration on a child. Environment changes closest to a field win for the same property. Put a specific modifier **before** a broader configuration in the modifier chain. `craftedPrompt(nil)` and `craftedLeading(nil)` explicitly hide inherited content. Rules append from outer to inner unless `replace: true` clears prior format checks. Required, configuration, code, amount and limit constraints remain in effect. System accessibility, protection and disabled state have priority. The shell owns its semantic caret tint, plain editor style and status colors. Override theme accents for a consistent caret and outline. Host fonts apply except on Terminal and the country-aware UIKit phone editor (which uses the system Dynamic Type body font).

## Compose motion and decoration

Open Showcase → Styles → an input category. Every shell style is displayed as its own editable preview under its family, including all four Trace styles. Studio still offers family/variation and independent title selection. All 48 identifiers remain available in Swift. The existing 20 legacy aliases preserve their mappings. Use `.craftedStyle(.floatingEdge)` for a label that rests inside when empty and unfocused, then slides onto the top border on focus or content. On compatible outlined shells, compose the same behavior with `.craftedTitle(.floatingEdge)`. Existing Floating and Notched are unchanged. See the [family catalog](Documentation/DESIGN.md#style-families) and [migration guide](Documentation/MIGRATION.md).

```swift
import SwiftUI
import CraftedTextField

struct AnimatedNameField: View {
    @State private var name = ""
    var body: some View {
        CraftedTextField("Full name", text: $name)
            .craftedStyle(.splitTrace)
            .craftedTitle(.shrinkUp)
            .craftedMetrics(.init(radius: 18, stroke: 1.25))
            .craftedMotion(.smooth)
    }
}
```

Floating raises on focus or content. Slide Up and Shrink Up raise only when content arrives and return when it is removed. The Trace family shares a rounded perimeter, with four travel routes. The Underline family shares leading, center and inward growth. Explicit invalid validation and the first invalid submit field receive a short, 4 pt shake; typing and warnings do not. The optional `.craftedCodeWave()` effect is restricted to OTP/PIN after successful validation of the current revision. It is format feedback, not proof of identity. Reduce Motion suppresses travel and displacement.

## Validation, data and accessibility

On blur evaluates touched input. On change runs local checks after edits and waits 350 ms before remote work. Submit waits for an explicit request. After feedback, corrections revalidate. Manual waits for a control or form request. A progress cue appears only after another 150 ms of actual remote work. A thrown non-cancellation error blocks submission and can be retried. Cancellation and old generations cannot complete a newer submission. Empty optional values stay neutral. Password whitespace is preserved.

Use an eager VStack in a ScrollView for validated forms. Lazy views may unmount offscreen fields. Give dynamic rows unique IDs and order. A duplicate eligible ID blocks submission. Nested forms maintain separate scopes. A new edit or membership change invalidates pending submission. Only the host decides when an account, email or code is verified.

English, Bangla and Arabic resources resolve at display time. Set SwiftUI locale and layout direction together when simulating RTL. Captions, hints and status descriptions remain available to assistive technology. Decorative symbols and individual code cells stay hidden from accessibility. Large type moves captions, counters and secondary content. Reduced motion removes displacement. Reduced transparency selects solid surfaces.

## Important boundaries

- Ordinary hard limits settle on blur, explicit validation or submission so a composing keyboard can finish. An over-limit draft may temporarily reach its binding. Protected fields preserve secret input and enforce length through validation. Numeric OTP and PIN perform immediate replacement filtering. Programmatic changes are never silently truncated.
- Concealed entry uses SecureField. The visibility toggle can use the native insertion point. The component cannot control the system keyboard, operating-system screenshots, pasteboard behavior of a revealed native editor or the host's storage. Never return input values in validation messages. Limit custom expressions to trusted patterns.
- Currency formatting at rest preserves the raw draft and rejects malformed grouping or excess precision. New edits use the active locale. Provide an explicit precision for special instruments. A PIN or OTP completion callback means full length only.
- SwiftUI selection and multiline editing are platform dependent. Watch and TV use basic native input. Use a host scroll callback when an ancestor owns the scroll view. Consult [verification](Documentation/VERIFICATION.md) for remaining device checks.

## Explore

- [Developer walkthrough](Documentation/DEVELOPER_GUIDE.md) and [DocC source](Sources/CraftedTextField/CraftedTextField.docc/CraftedTextField.md)
- [Native comparisons](Documentation/DESIGN.md), [original visual guide](Docs/Handoff/VISUAL_GUIDE.html) and [design tokens](Docs/Handoff/Reference/DesignTokens.json)
- [105 compiled examples](Documentation/Generated/CompiledExamples.swift), [Showcase](Examples/Showcase/Showcase) and [cross-platform preview gallery](Examples/FieldGallery.swift)
- [Test commands](CONTRIBUTING.md), [progress](PROGRESS.md) and [changelog](CHANGELOG.md)

No distribution license has been selected. The package has not been published.
## Advanced input components

The same 48 field shells style ten input categories in Showcase: Text Field, Secure Field,
Multiline, OTP, PIN, Token / Tag / Chip, Rich Text, Combo Box / Autocomplete, Search Bar and Phone Number.
Each category groups separate live previews into 16 families; no shell variant is hidden in a picker.
Each component category also exposes its own independent designs, for 584 interactive previews:
27 OTP segment styles, 27 PIN segment styles, 11 secure-field styles, 11 search layouts,
12 chip appearances, 8 suggestion layouts and 8 rich-text toolbar layouts.
Compose these with any shell, theme and motion settings; shared names such as Tile, Orbit,
Capsule, Rail and Trace retain the corresponding visual language.

```swift
import SwiftUI
import CraftedTextField

struct AdvancedFields: View {
    @State private var tags = ["Swift"]
    @State private var notes = NSAttributedString(string: "")
    @State private var city = ""
    @State private var query = ""
    @State private var otp = ""
    @State private var pin = ""
    @State private var password = ""

    var body: some View {
        VStack {
            CraftedTokenInput("Skills", tokens: $tags, maximum: 8, chipStyle: .outlined)
                .craftedStyle(.trace)
            CraftedRichTextEditor("Notes", text: $notes)
                .craftedStyle(.floatingEdge)
                .craftedRichTextStyle(.stacked)
            CraftedComboBox("City", text: $city, options: ["Dhaka", "Tokyo"], match: .prefix)
                .craftedStyle(.splitTrace)
                .craftedComboStyle(.tile)
            CraftedSearchBar(text: $query, onSubmit: { _ in })
                .craftedStyle(.searchGlow)
                .craftedSearchStyle(.expandable)
            CraftedTextField.otp(text: $otp).craftedCodeCellStyle(.gradientTrace)
            CraftedTextField.pin(text: $pin).craftedCodeCellStyle(.grouped)
            CraftedTextField.password(text: $password)
                .craftedStyle(.outline)
                .craftedSecureStyle(.shield)
        }
    }
}
```

- Tokens: explicit Add or Return commits comma/newline-separated values, optionally deduplicated
  and capacity-limited. Chip appearance is independent of the field shell.
- Rich text: native attributed-string binding with bold, italic, underline and strikethrough.
  Formatting applies to the selection or future typing. On TV/Watch, the document is displayed
  without destructive conversion; rich editing is unavailable. Intended for ordinary documents,
  not passwords. Not all single-line validation/form modifiers apply to a rich document.
- Combo box: host-supplied local choices, contains/prefix filtering, a bounded suggestions list and
  selection callback. Free text remains allowed.
- Search: explicit submit plus optional cancellation-aware debounced query callback. The caller owns
  its search results and any networking.
- Secure fields: automatic, tile, orbit, capsule, outline, shield, inline, split, concealed,
  meter and checklist. Meter/checklist communicate illustrative composition requirements, not
  password strength or security guarantees. Concealed suppresses the reveal control.
- Search layouts: automatic, minimal, tile, orbit, capsule, outline, inline, split, banner,
  expandable and cancel. Submit/cancel callbacks remain host-owned.
- OTP/PIN: automatic, outline, underline, capsule, square, connected, minimal, native, tile,
  orbit, rail, split, ticket, brackets, frame, dashed, dotted, gradient, doubleLine, trace,
  splitTrace, gradientTrace, cornerTrace, grouped, badge, focusSweep and inset.
  Length is configurable (4–8); narrow, accessibility-sized and TV/Watch layouts use the native
  editor fallback. PIN remains masked; the segment view never becomes a separate text input.

## Phone country selection and interaction styling

`CraftedTextField.phone(text:)` now displays the locale-preferred country (Bangladesh
fallback), flag and calling code in the leading slot. The attached searchable panel
opens below it. The editor formats national digits while keeping the binding as an
unformatted national draft. The default country metadata covers common destinations
and may be replaced with host-supplied metadata. Grouping is a display hint, not
full international numbering-plan or E.164 validation. Explicit prefix/digit calls
retain their fixed-prefix behavior; pass `countrySelection: false` for the earlier
unrestricted phone input behavior.

```swift
import SwiftUI
import CraftedTextField

struct CountryPhoneExample: View {
    @State private var nationalDigits = ""
    @State private var country = CraftedPhoneCountry.common[0]
    @State private var code = ""
    @State private var city = ""

    var body: some View {
        VStack {
            CraftedTextField.phone(text: $nationalDigits, country: $country)
                .craftedStyle(.tile)
                .craftedClearStyle(.orbit)
            CraftedTextField.otp(text: $code)
                .craftedCodeCellStyle(.trace)
                .craftedCompletionAnimation(.centerOut, duration: 0.3, stagger: 0.04)
            CraftedComboBox("City", text: $city, options: ["Dhaka", "Tokyo"])
                .craftedComboDropdown(.menu)
                .craftedClearStyle(.outline)
        }
    }
}
```

Completion animation supports automatic matching, wave, reverse wave, center-out,
edges-in, simultaneous, bounce, ripple, trace, cascade and none. Duration and stagger
are configurable and Reduce Motion is respected. Explicit code completion indicates
full local input, not authentication. Password animation follows settled local
validation. The legacy `craftedCodeWave` remains validation-bound.
Combo dropdown presentation may be native menu, floating panel or inline. Clear
appearance is independent of clear visibility and supports automatic, plain, circle,
filled, tile, orbit, capsule, outline, text and soft.

### PIN masking, required markers and floating suggestions

`craftedPINMask(size:symbol:)` selects small (8 pt), medium (12 pt, default)
or large (17 pt) projected dots, or a similarly scaled asterisk. It does not
change the underlying masked PIN; native SecureField fallbacks use system masking.
Required asterisks use the theme's error color (red by default), independent
of focus and title color. Override with `craftedRequiredMarkerColor(.orange)`.

Floating combo suggestions are an anchored overlay, not an extra row. Their
measured content determines the scrollable height up to 224 pt (plus panel padding).
For deeper custom card hierarchies, apply `craftedFloatingDropdownLayer()` to
the containing sibling card to raise it while a descendant dropdown is open.
The native menu mode falls back to inline suggestions on watchOS.

On UIKit platforms the country-aware phone editor commits formatted text and a
clamped native caret together in a single UITextField, without cross-snapshot
String.Index values. It uses the system Dynamic Type body font. Other platforms
retain their SwiftUI editor and let the platform manage its caret. Editing keeps
national digits in the binding; the supplied country formats are display grouping
metadata, not full international numbering-plan validation.
