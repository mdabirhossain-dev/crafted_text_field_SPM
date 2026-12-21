#if canImport(UIKit) && (os(iOS) || os(visionOS))
    import SwiftUI
    import UIKit

    /// A single native editor with atomic text/range replacement. SwiftUI's selection binding
    /// cannot safely represent two different snapshots when grouping adds or removes spaces.
    struct PhoneNativeEditor: UIViewRepresentable {
        let display: String
        let prompt: String
        let label: String
        let hint: String
        let color: Color
        let placeholderColor: Color
        let accent: Color
        let alignment: TextAlignment
        let enabled: Bool
        @Binding var focused: Bool
        let edit: (String, Int) -> PhoneEditSnapshot
        let submit: () -> Void

        func makeCoordinator() -> Coordinator { Coordinator(parent: self) }

        func makeUIView(context: Context) -> UITextField {
            let field = UITextField()
            field.delegate = context.coordinator
            field.keyboardType = .phonePad
            field.textContentType = .telephoneNumber
            field.autocorrectionType = .no
            field.autocapitalizationType = .none
            field.borderStyle = .none
            field.clearButtonMode = .never
            field.font = .preferredFont(forTextStyle: .body)
            field.adjustsFontForContentSizeCategory = true
            field.setContentHuggingPriority(.defaultLow, for: .horizontal)
            field.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
            field.semanticContentAttribute = .forceLeftToRight
            return field
        }

        func updateUIView(_ field: UITextField, context: Context) {
            context.coordinator.parent = self
            if field.text != display { field.text = display }
            field.isEnabled = enabled
            field.textColor = UIColor(color)
            field.tintColor = UIColor(accent)
            field.textAlignment = alignment == .center ? .center : alignment == .trailing ? .right : .left
            field.accessibilityLabel = label
            field.accessibilityHint = hint
            field.attributedPlaceholder = NSAttributedString(
                string: prompt, attributes: [.foregroundColor: UIColor(placeholderColor)])
            if focused != field.isFirstResponder {
                // First-responder changes can trigger delegate callbacks; defer past SwiftUI's update.
                DispatchQueue.main.async { [weak field, weak coordinator = context.coordinator] in
                    guard let field, let coordinator, field.window != nil else { return }
                    if coordinator.parent.focused && coordinator.parent.enabled {
                        if !field.isFirstResponder { field.becomeFirstResponder() }
                    } else if field.isFirstResponder {
                        field.resignFirstResponder()
                    }
                }
            }
        }

        func sizeThatFits(_ proposal: ProposedViewSize, uiView: UITextField, context: Context) -> CGSize? {
            CGSize(
                width: proposal.width ?? uiView.intrinsicContentSize.width,
                height: max(24, uiView.intrinsicContentSize.height))
        }

        final class Coordinator: NSObject, UITextFieldDelegate {
            var parent: PhoneNativeEditor
            init(parent: PhoneNativeEditor) { self.parent = parent }

            func textField(
                _ textField: UITextField, shouldChangeCharactersIn range: NSRange,
                replacementString string: String
            ) -> Bool {
                let current = textField.text ?? ""
                guard let swiftRange = Range(range, in: current) else { return false }
                let proposed = current.replacingCharacters(in: swiftRange, with: string)
                let proposedOffset = min(proposed.utf16.count, range.location + string.utf16.count)
                let prefix = String(decoding: proposed.utf16.prefix(proposedOffset), as: UTF16.self)
                let snapshot = parent.edit(proposed, Digits.convert(prefix).count)
                textField.text = snapshot.display
                // The offset is created against the newly assigned UITextField text, not a stale String.
                let offset = min(snapshot.display.utf16.count, max(0, snapshot.caretUTF16))
                if let position = textField.position(from: textField.beginningOfDocument, offset: offset) {
                    textField.selectedTextRange = textField.textRange(from: position, to: position)
                }
                return false
            }
            func textFieldDidBeginEditing(_ textField: UITextField) {
                if !parent.focused { parent.focused = true }
            }
            func textFieldDidEndEditing(_ textField: UITextField) {
                if parent.focused { parent.focused = false }
            }
            func textFieldShouldReturn(_ textField: UITextField) -> Bool {
                parent.submit()
                return true
            }
        }
    }
#endif
