# Implementing a feature with CraftedTextField

## Pick an editing policy

Use the labeled presets for new integrations. Select a sign-in password when the server already knows the password. Use a new-password preset when creating credentials. The default new-password check requires eight Characters, one uppercase letter and one number. Pass explicit rules for other policies. Rebuild confirmation with the current original value. Changes to that dependency invalidate an outstanding result and recheck a touched confirmation.

Choose a plain field for an application-specific format. The following fixture compiles in the client target.

```swift
import SwiftUI
import CraftedTextField

struct ReferenceEditor: View {
    @State private var reference = ""
    @State private var status = CraftedStatus.neutral
    @State private var control = CraftedFieldControl()

    var body: some View {
        VStack {
            CraftedTextField("Reference", text: $reference, prompt: "AB-1234")
                .craftedRules([.regex(#"[A-Z]{2}-[0-9]{4}"#, message: "Use AB-1234 format.")])
                .craftedRequired()
                .craftedControl(control)
                .craftedStatus($status)
                .craftedValidation(.manual)
                .craftedStyle(.rail)
            Button("Check") { Task { await control.validate() } }
        }
    }
}
```

A trusted expression is lazily compiled on a validation task and reused while its configuration remains active. Whole-string matching is the default. Pass `mode: .contains` for substring matching. The engine rejects patterns longer than 1,024 UTF-8 bytes and limits matching to 4,096 UTF-16 units. Avoid expressions with pathological backtracking. Cancellation suppresses obsolete results and cannot interrupt a single Foundation regex operation already executing.

## Supply rules

```swift
import CraftedTextField

struct DirectoryRules {
    let reserved: CraftedRule = .custom(id: "handle.reserved") { text in
        text.lowercased() == "admin" ? .invalid("Choose another name.") : .valid
    }

    func availability(check: @escaping @Sendable (String) async throws -> Bool) -> CraftedRule {
        .async(id: "handle.available") { value in
            try Task.checkCancellation()
            let available = try await check(value)
            return available ? .valid : .invalid("That name is taken.")
        }
    }
}
```

Use `.custom("advice", severity: .warning) { ... }` to return an optional CraftedText. Nil accepts the value. The first warning survives unless a blocking issue occurs. All local checks precede the asynchronous batch. Give a captured policy a new integer revision when it changes. A host search callback should check cancellation before applying its results. The Showcase directory delays its first response for two seconds to exercise a cancellation-ignoring client.

## Control submission

Keep a `@StateObject private var form = CraftedFormController()` in the host and pass it to `CraftedForm(control: form)`. A submit button supplies the async success action. Call `await form.validate()` for a Boolean or `await form.validateReport()` for ordered failures. `await form.focusFirstInvalid()` repositions the first issue. `resetValidation()` preserves drafts. `resetToInitialValues()` restores ordinary initial drafts and clears protected values. Only mounted eligible members participate.

Before sending a host request, capture `form.revision(for: "email")`. Apply its response with `form.setError("Choose another address.", for: "email", revision: revision)`. A false result signals a stale revision, an ambiguous ID or a removed field. Pass nil to remove the error. The static modifier `craftedMessage(.error(...))` is also available. Its error clears on an accepted edit. For a repeated identical response prefer the revision API.

## Combine existing features before adding a style

Resolve a built-in variant through StyleDefaults.swift. Use a new typed border route, symbol or surface property when needed; do not duplicate the native input or validation pipeline. Showcase's StyleFamily catalog must cover all public IDs once. Add regression cases for the combination and the generator before changing the catalog.

```swift
import SwiftUI
import CraftedTextField

struct MotionComparisonField: View {
    @State private var city = ""
    var body: some View {
        CraftedTextField("City", text: $city, prompt: "Dhaka")
            .craftedStyle(.centerUnderline)
            .craftedTitle(.slideUp)
            .craftedMotion(.smooth)
    }
}
```

Inside-moving labels reserve 66 pt before content arrives. Focus-or-content Floating is the legacy behavior; Slide Up and Shrink Up use the binding's presence only. For a caption that starts inside the field and settles on the top outline, choose `.craftedStyle(.floatingEdge)` or compose `.craftedTitle(.floatingEdge)` with an outlined style. The label stays raised while focused or nonempty, even after blur, and lowers when both conditions are false. A separate prompt appears only while raised. The layout reserves top space before the animation and retains one native editor. Shells without a complete top border use the inside-floating presentation; narrow or accessibility layouts can use an above-caption fallback. Radius, fill and base stroke overrides do not change the chosen title. Use `.craftedTitle(.automatic)` to restore a variant's default. Use explicit validation to demonstrate the error shake, and opt in to the validated code wave for OTP or PIN. System Reduce Motion takes priority.

## Component-specific variants

Choose an outer shell with `craftedStyle`, then independently select the component layout:
`craftedCodeCellStyle` (27), `craftedSecureStyle` (11), `craftedSearchStyle` (11),
`craftedComboStyle` (8), `craftedRichTextStyle` (8), or the token input's `chipStyle`
(12). The theme resolves on both layers. All cases are independently discoverable in the
corresponding Showcase category, including the four segmented Trace treatments.
The native editor is not replaced on each visual change. Concealed secure entry never
offers reveal; meter and checklist show example composition requirements rather than a
claim of password strength. Rich text on TV and Watch is display-only.

## Write a decoration

```swift
import SwiftUI
import CraftedTextField

struct BrandBorder: CraftedFieldStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.content
            .padding(.horizontal, 16)
            .frame(minHeight: 56)
            .background(.background, in: RoundedRectangle(cornerRadius: 14))
            .overlay {
                RoundedRectangle(cornerRadius: 14)
                    .strokeBorder(configuration.resolvedEdge,
                                  lineWidth: configuration.isFocused ? 2 : 1)
                    .allowsHitTesting(false)
            }
    }
}
```

Attach with `craftedFieldStyle(BrandBorder())`. Render content once. Custom decoration supplies the perimeter, while the package maintains the label, messages and live row. Use semantic slots, direction and accessibility settings to adapt the design. Avoid storing the opaque view. Give custom buttons accessible names and adequate targets.

## Troubleshooting

| Symptom | Action |
| --- | --- |
| Field is skipped | Check mounting, enabled state, read-only mode and ID collisions. |
| Error cannot be reached | Place the whole form in an eager scroll container or pass a scrollTo closure to CraftedForm. |
| Extra outline | Remove any host editor border and give a custom decoration exactly one perimeter. |
| Check runs too often | Keep rule IDs and revisions stable and avoid a second host-side validation timer. |
| Paste loses zeros | Keep codes as strings. Amounts use Decimal after a successful commit. |
| English fallback | Supply locale on the field or parent. For host translations use the localized initializer or a resource message. |
| Keyboard selection resets | Keep view identity, IDs and preset stable. Do not put .id(locale) around a live editor. |
| iOS UI test cannot launch | Install the target runtime in Xcode, select an available destination, and use the Showcase scheme. |

The full original brief and its target examples are under Docs/Handoff. The compiled client fixtures and public signatures in Sources are the implementation reference.
