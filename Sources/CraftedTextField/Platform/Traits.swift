import SwiftUI

extension View {
    @ViewBuilder func traits(_ kind: Preset) -> some View {
        #if os(iOS) || os(visionOS)
            switch kind {
            case .name: textContentType(.name).textInputAutocapitalization(.words)
            case .email:
                keyboardType(.emailAddress).textContentType(.emailAddress).textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            case .url:
                keyboardType(.URL).textContentType(.URL).textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            case .password:
                textContentType(.password).textInputAutocapitalization(.never).autocorrectionDisabled()
            case .newPassword, .confirm:
                textContentType(.newPassword).textInputAutocapitalization(.never).autocorrectionDisabled()
            case .username:
                textContentType(.username).textInputAutocapitalization(.never).autocorrectionDisabled()
            case .otp(_, let pin):
                keyboardType(.numberPad).textContentType(pin ? nil : .oneTimeCode).autocorrectionDisabled()
            case .phone: keyboardType(.phonePad).textContentType(.telephoneNumber)
            case .amount: keyboardType(.decimalPad)
            case .search: submitLabel(.search)
            default: self
            }
        #elseif os(macOS)
            switch kind {
            case .email: textContentType(.emailAddress).autocorrectionDisabled()
            case .name: textContentType(.name)
            case .password: textContentType(.password)
            case .newPassword, .confirm: textContentType(.newPassword)
            case .username: textContentType(.username).autocorrectionDisabled()
            case .otp(_, false): textContentType(.oneTimeCode)
            case .search: submitLabel(.search)
            default: self
            }
        #else
            self
        #endif
    }
    @ViewBuilder func plainEditor() -> some View {
        #if os(tvOS) || os(watchOS)
            self
        #else
            textFieldStyle(.plain).focusEffectDisabled()
        #endif
    }
    @ViewBuilder func selectable(_ safe: Bool) -> some View {
        #if os(iOS) || os(macOS) || os(visionOS)
            if safe { textSelection(.enabled) } else { textSelection(.disabled) }
        #else
            self
        #endif
    }
    @ViewBuilder func touchFeedback() -> some View {
        #if os(iOS) || os(visionOS)
            hoverEffect(.highlight)
        #else
            self
        #endif
    }
}
