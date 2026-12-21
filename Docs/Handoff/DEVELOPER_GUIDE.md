# Developer guide · CraftedTextField

These are target APIs to implement. Add each recipe to a separate client of the package as a compile test. The sample assumes SwiftUI, Swift 6 and the deployment floors in the manifest.

## 1. Install and bind

After the library target exists, use Xcode’s Add Package Dependencies flow and choose the local package root. Link the CraftedTextField product to the app target. A SwiftPM client can use the following entries in its own manifest. Adjust the relative path to the checkout.

```swift
// In the client's package dependencies
.package(path: "../CraftedTextField")

// In the importing target's dependencies
.product(name: "CraftedTextField", package: "CraftedTextField")
```

```swift
import SwiftUI
import CraftedTextField

struct ContactEditor: View {
    @State private var email = ""

    var body: some View {
        CraftedTextField.email(text: $email)
            .craftedRequired()
            .craftedStyle(.orbit)
            .craftedHelper("We’ll send your receipt here.")
            .craftedValidation(.onBlur)
            .craftedHaptics(.validation)
            .padding()
    }
}
```

The app owns the string. The field owns transient focus, validation, pending work, reveal state and safe undo. Use a projected binding from a view model just as you would for a native TextField. An immutable preview binding cannot demonstrate editing.

## 2. Configure a form once

```swift
struct SignInForm: View {
    @State private var email = ""
    @State private var password = ""
    let authenticate: @MainActor (String, String) async -> Void

    var body: some View {
        CraftedForm {
            CraftedTextField.email(text: $email)
                .craftedID("email", order: 0)
                .craftedRequired()
                .craftedStyle(.tile)
            CraftedTextField.password(text: $password)
                .craftedID("password", order: 1)
                .craftedRequired()
            CraftedSubmitButton("Continue") {
                await authenticate(email, password)
            }
        }
        .craftedStyle(.adaptive)
        .craftedMotion(.spring)
        .craftedHaptics(.automatic)
        .craftedValidation(.onBlur)
    }
}
```

Both fields inherit motion, validation and feedback. Email uses Tile while Password uses Adaptive. An empty submission presents both issues and focuses Email. A user edit during outstanding validation invalidates that attempt. Avoid attaching a second submit gesture around the button.

The coordinator should offer a programmatic handle, for example `CraftedFormController` held by the host. Expose `validate() async` returning a report of ordered issues, `focusFirstInvalid()`, `resetValidation()` and a distinct value-reset action. Keep values in app bindings. Accept external issues with field ID and value revision. For long lazy forms supply a model-level source of fields or keep validation participants mounted.

## 3. Presets, rules and focus

```swift
@State private var code = ""
@State private var amount = ""
@State private var reference = ""
@FocusState private var active: Slot?
enum Slot: Hashable { case reference, amount }

@ViewBuilder var paymentFields: some View {
    CraftedTextField("Reference", text: $reference, prompt: "AB-1234")
        .craftedRequired()
        .craftedRules([
            .regex(#"[A-Z]{2}-[0-9]{4}"#, message: "Use AB-1234 format.")
        ])
        .craftedFocused($active, equals: .reference)
        .craftedStyle(.rail)
    CraftedTextField.amount(text: $amount, currency: "BDT")
        .craftedFocused($active, equals: .amount)
        .craftedStyle(.ledger)
    CraftedTextField.otp(text: $code, length: 6)
        .craftedRequired()
        .craftedHaptics(.automatic)
}
```

Keep OTP as a string, including leading zeros. Treat an amount string as a draft until conversion succeeds. Persist Decimal or a domain-specific money type in the host. Inject locale explicitly in tests. A field with no required rule accepts empty input.

### Rule extension point

Use a localized message object for failures. Design the following factory syntax so client code can compose reusable checks without touching editor internals.

```swift
let reserved: CraftedRule = .custom(id: "handle.reserved") { text in
    text.lowercased() == "admin" ? .invalid("Choose another name.") : .valid
}

let availability: CraftedRule = .async(id: "handle.available") { value in
    try Task.checkCancellation()
    let free = try await directory.isAvailable(value)
    return free ? .valid : .invalid("That name is taken.")
}
```

The host supplies a Sendable directory client. The library owns debounce, cancellation, error mapping and revision checks. Put cheap checks first, return a single localized issue from each rule and never log content. A thrown cancellation is silent. Do not memoize results against a password, code or raw identifying value.

## 4. Theme, slots and custom styles

Support a local value-based configuration. For example, `CraftedConfiguration(style: .tile, size: .regular, clear: .whileEditing)` must work with `.craftedConfiguration(...)`. The resolving layer fills absent values. An explicit `.craftedClear(.never)` overrides the reusable configuration. Test each property rather than replacing the inherited configuration wholesale.

```swift
CraftedTextField("Account label", text: $label)
    .craftedLeading { Image(systemName: "tag") }
    .craftedTrailing {
        Button("Help", action: showHelp)
    }
    .craftedLimit(40, mode: .soft, showsCounter: true)
    .craftedMotion(.smooth)
```

For a custom renderer provide an associated Body, a typed configuration and a stable, opaque content slot containing the real editor. The client supplies decoration only. Expose a separate `.craftedFieldStyle(...)` overload for user-defined styles to avoid collisions with built-in enum cases.

```swift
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

The shell supplies the title and messages outside this example’s content slot. Custom style content should not instantiate another editor or receive raw secrets. A custom symbol without an action is decorative. A custom button must expose an accessible name.

## 5. Suggested internal contracts

- `FieldState` stores flags, revision, touched state, issue and pending generation. `FieldEvent` models edit, focus change, clear, undo, validation response, submission and removal. A pure transition returns the next state and effects.
- `ConfigurationResolver` overlays sparse values, then applies the non-negotiable privacy and accessibility rules. `AppearanceResolver` maps state and tokens into foreground, edge, message, slots and animation values.
- `EditPolicy` accepts the previous string, selection and proposed replacement. Produce a committed edit and remapped caret. Invalidate stale String.Index values after each mutation. Convert UTF-16 bridge ranges safely.
- `ValidationRunner` accepts a snapshot and a policy. Return structured issues. `FieldCoordinator` owns the cancellable task. `FormCoordinator` holds stable IDs and short-lived validation and focus handles. Avoid a field–form retain cycle.
- `FeedbackSink` and the undo clock are injectable. Keep them private by default. A fake clock should advance 4,999 ms and 5,000 ms deterministically. Do not slow CI with real sleeps.

## 6. Troubleshooting

| Symptom | Verify |
| --- | --- |
| Border inside the field | Apply plain text-field styling at the editor boundary. Keep the outer rendering separate. Check native focus on Mac and TV. |
| Caret jumps | Avoid formatting or replacing the entire binding on every edit. Preserve editor identity and convert selection relative to the new string. |
| Duplicate feedback | Consume a single event token and let form submit own the gesture. Avoid triggering feedback in body recomputation. |
| Old availability result wins | Compare generation and membership after every await, including cancellation-ignoring test doubles. |
| Invalid field stays offscreen | Check stable ordering and eager registration. Scroll first, then focus after layout. |
| Translation falls back | Confirm defaultLocalization, resource processing, module bundle and a live locale environment. |
| watchOS or tvOS fails to compile | Use the basic TextField initializer without the selection binding. Keep unsupported content-type or keyboard traits behind platform checks. |
| visionOS 2 rejects haptic API | Keep the entire SwiftUI sensory feedback call inside the availability branch. Render visual status outside it. |

## 7. Documentation deliverables

Ship an installation page, a short preset reference, the configuration table with defaults, complete validation and timing semantics, migration notes, customization tutorial, accessible error examples, platform caveats and a release verification table. Test examples against the public module without `@testable import`. Distinguish the sample's mock services from host integration. Keep actual personal values out of docs, screenshots, snippets and logs.
