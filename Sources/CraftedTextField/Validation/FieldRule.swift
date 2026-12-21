import Foundation

/// Lightweight local checks for the sample. Format checks don't verify a person's identity.
public enum FieldRule: Equatable, Sendable {
    /// Skip all sample checks.
    case none
    /// Require a nonempty value before running format checks.
    case required
    /// Require at least two trimmed characters.
    case name
    /// Check practical address syntax without claiming deliverability.
    case email
    /// Explicit registration criteria with configurable length and character classes.
    case password
    /// Check a 3 to 16 character sample identifier.
    case username
    /// Compare the draft with its original.
    case confirmation(String)
    /// Require this many ASCII code digits.
    case otp(Int)
    /// Check the digit count without including the country prefix.
    case phone(prefix: String, digits: Int)
    /// Validate the original positive amount sample.
    case amount(currency: String)
    /// Match a trusted legacy expression against the entire value.
    case pattern(String)
    /// Check a note using Swift Character counts.
    case notes(limit: Int)
    /// Accept empty and nonempty search queries.
    case search

    /// Return the original English sample error or nil. Use CraftedRule for localized UI.
    public func error(for text: String) -> String? {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        if self == .none || self == .search { return nil }
        guard !trimmed.isEmpty else { return "This field is required." }

        func matches(_ pattern: String) -> Bool {
            guard let regex = try? Regex<AnyRegexOutput>(pattern) else { return false }
            return text.wholeMatch(of: regex) != nil
        }
        switch self {
        case .none, .required, .search:
            return nil
        case .name:
            return trimmed.count >= 2 ? nil : "Enter at least two characters."
        case .email:
            return matches(#"[^\s@]+@[^\s@]+\.[^\s@]+"#) ? nil : "Enter a complete email address."
        case .password:
            guard text.count >= 8, text.contains(where: \.isUppercase),
                text.contains(where: \.isNumber)
            else {
                return "Use 8 characters, an uppercase letter and a number."
            }
            return nil
        case .confirmation(let original):
            return text == original ? nil : "Passwords don't match."
        case .username:
            return matches("[a-zA-Z][a-zA-Z0-9_]{2,15}")
                ? nil : "Start with a letter. Use 3–16 letters, digits or underscores."
        case .otp(let length):
            return text.count == length && text.allSatisfy { $0.isASCII && $0.isNumber }
                ? nil : "Enter \(length) digits."
        case .phone(_, let digits):
            return text.count == digits && text.allSatisfy { $0.isASCII && $0.isNumber }
                ? nil : "Enter \(digits) digits after the country code."
        case .amount:
            guard matches(#"[0-9]{1,12}(\.[0-9]{1,2})?"#),
                let amount = Decimal(string: text, locale: Locale(identifier: "en_US_POSIX")),
                amount > 0
            else { return "Enter a positive amount with up to two decimal places." }
            return nil
        case .pattern(let expression):
            guard (try? Regex<AnyRegexOutput>(expression)) != nil else {
                return "Check the regular expression."
            }
            return matches(expression) ? nil : "The value doesn't match the pattern."
        case .notes(let limit):
            return text.count <= limit ? nil : "Remove \(text.count - limit) characters."
        }
    }

    var canUndoClear: Bool {
        if case .otp = self { return false }
        return !secure
    }

    var secure: Bool {
        switch self {
        case .password, .confirmation: true
        default: false
        }
    }

    var symbol: String {
        switch self {
        case .name: "person"
        case .email: "envelope"
        case .password, .confirmation: "lock"
        case .otp: "number"
        case .phone: "phone"
        case .amount: "banknote"
        case .pattern: "chevron.left.forwardslash.chevron.right"
        case .username: "at"
        case .notes: "pencil"
        case .search: "magnifyingglass"
        default: "textformat"
        }
    }

    /// Keep the binding unformatted. Only format for display after editing ends.
    func display(_ raw: String, locale: Locale) -> String {
        guard !raw.isEmpty, error(for: raw) == nil else { return raw }
        switch self {
        case .amount(let code):
            guard let amount = Decimal(string: raw, locale: Locale(identifier: "en_US_POSIX")) else {
                return raw
            }
            return amount.formatted(.currency(code: code).locale(locale))
        case .phone(let prefix, _):
            let digits = Array(raw)
            let splits = prefix == "+880" ? [4, 7] : [3, 6]
            return digits.enumerated().map { index, digit in
                (splits.contains(index) ? " " : "") + String(digit)
            }.joined()
        default: return raw
        }
    }
}
