# ``CraftedTextField``

Build native, localized SwiftUI forms from bindings and reusable validation rules.

## Overview

Start with a standalone preset and pass a writable string binding. Add a form when several fields must validate as a single operation. Your app supplies any asynchronous service.

```swift
import SwiftUI
import CraftedTextField

struct ReceiptField: View {
    @State private var email = ""
    var body: some View {
        CraftedTextField.email(text: $email)
            .craftedRequired()
            .craftedStyle(.orbit)
            .craftedValidation(.onBlur)
    }
}
```

The library requires iOS or iPadOS 18, Catalyst 18, macOS 15, tvOS 18, watchOS 11 or visionOS 2. Code entry uses one native editor. A clear snapshot never contains a password, PIN or OTP.

The package maintains 48 stable style identifiers. Showcase organizes every shell into 16 families across nine dedicated input categories. All shell variants, including the four Trace styles, have their own editable demos. Compose a title animation with a trace or underline using independent modifiers. See <doc:FieldIntegration> for an importing example. Code wave is optional and activates only after successful validation of the current code revision; it is not authentication. Reduced motion snaps custom transitions and suppresses shake.

## Topics

### Tutorials

- <doc:FieldIntegration>

### Fields and coordination

- ``CraftedTextField/CraftedTextField``
- ``CraftedForm``
- ``CraftedSubmitButton``
- ``CraftedFormControl``
- ``CraftedFieldControl``
- ``CraftedFormReport``

### Advanced input components

- ``CraftedTokenInput``
- ``CraftedChipStyle``
- ``CraftedRichTextEditor``
- ``CraftedComboBox``
- ``CraftedSuggestionMatch``
- ``CraftedSearchBar``
- ``CraftedCodeCellStyle``

### Editing and validation

- ``CraftedRule``
- ``CraftedIssue``
- ``CraftedStatus``
- ``CraftedAmount``
- ``CraftedText``
- ``ValidationTrigger``

### Styling

- ``CraftedStyle``
- ``CraftedConfiguration``
- ``CraftedTheme``
- ``CraftedTitle``
- ``CraftedMetrics``
- ``CraftedFieldStyle``
- ``CraftedStyleConfiguration``
- ``CraftedHaptics``
- ``CraftedMotion``
