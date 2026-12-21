import SwiftUI

enum Preset: Equatable, Sendable {
    case text, name, email, password, newPassword
    case confirm(String)
    case username
    case otp(Int, Bool)
    case phone(String?, Int?)
    case amount(CraftedAmount)
    case search, url
    case notes(ClosedRange<Int>)
    case pattern(String)
    var password: Bool {
        switch self {
        case .password, .newPassword, .confirm: true
        default: false
        }
    }
    var code: Int? {
        if case .otp(let n, _) = self { return n }
        return nil
    }
    var masked: Bool {
        if case .otp(_, let flag) = self { return flag }
        return false
    }
    var protected: Bool { password || code != nil }
    var amount: CraftedAmount? {
        if case .amount(let p) = self { return p }
        return nil
    }
    var lines: ClosedRange<Int>? {
        if case .notes(let lines) = self { return lines }
        return nil
    }
    var affix: String? {
        switch self {
        case .phone(let prefix, _): prefix
        case .amount(let policy): policy.currency
        default: nil
        }
    }
    var symbol: String {
        switch self {
        case .text: "textformat"
        case .name: "person"
        case .email: "envelope"
        case .password, .newPassword, .confirm: "lock"
        case .username: "at"
        case .otp: "number"
        case .phone: "phone"
        case .amount: "banknote"
        case .search: "magnifyingglass"
        case .url: "link"
        case .notes: "pencil"
        case .pattern: "chevron.left.forwardslash.chevron.right"
        }
    }
    var rules: [CraftedRule] {
        switch self {
        case .email: [.email]
        case .newPassword: [.password()]
        case .confirm(let original): [.equals(original)]
        case .username: [.regex("[a-zA-Z][a-zA-Z0-9_]{2,15}", message: .package("username.invalid"))]
        case .phone(_, let digits): digits.map { [.digits(ascii: true), .exact($0)] } ?? [.phone]
        case .url: [.url]
        case .pattern(let source): [.regex(source)]
        default: []
        }
    }
}

/// One native editor. A binding is the sole source of the editable value.
public struct CraftedTextField: View {
    /// Async compatibility closure returning a correction or nil.
    public typealias RemoteCheck = @Sendable (String) async -> String?
    let title: CraftedText
    let prompt: CraftedText?
    @Binding var text: String
    let preset: Preset
    var attempt = 0
    var initialLimit: CraftedLimit = .unlimited
    var initialRules: [CraftedRule] = []
    var legacy: FieldRule?
    var completion: (@MainActor () -> Void)?
    var search: (@Sendable (String) async -> Void)?
    var phoneCountries: [CraftedPhoneCountry] = []
    var phoneCountry: Binding<CraftedPhoneCountry>?

    init(_ label: CraftedText, _ text: Binding<String>, _ preset: Preset, prompt: CraftedText? = nil) {
        self.title = label
        self._text = text
        self.preset = preset
        self.prompt = prompt
    }
    /// Build a plain text field or supply a legacy v2 rule and submission attempt.
    public init(
        _ title: String, text: Binding<String>, prompt: String? = nil, rule: FieldRule = .none,
        attempt: Int = 0, check: RemoteCheck? = nil
    ) {
        let kind: Preset =
            switch rule {
            case .none, .required: .text
            case .name: .name
            case .email: .email
            case .password: .newPassword
            case .confirmation(let original): .confirm(original)
            case .username: .username
            case .otp(let n): .otp(n, false)
            case .phone(let p, let d): .phone(p, d)
            case .amount(let code): .amount(.init(currency: code))
            case .pattern(let pattern): .pattern(pattern)
            case .notes: .notes(2...5)
            case .search: .search
            }
        self.init(.verbatim(title), text, kind, prompt: prompt.map(CraftedText.verbatim))
        self.attempt = attempt
        if rule != .none { legacy = rule }
        if case .notes(let n) = rule { initialLimit = .soft(n) }
        if let check {
            initialRules = [.async("availability") { value in await check(value).map(CraftedText.verbatim) }]
        }
    }
    /// Localized captions retain the host resource's bundle and table.
    public init(
        localized title: LocalizedStringResource, text: Binding<String>, prompt: LocalizedStringResource? = nil
    ) {
        self.init(.resource(title), text, .text, prompt: prompt.map(CraftedText.resource))
    }
    /// Use literal content without attempting localization.
    public init(verbatim title: String, text: Binding<String>, prompt: String? = nil) {
        self.init(title, text: text, prompt: prompt)
    }
    /// The native SwiftUI hierarchy for this component.
    public var body: some View { FieldView(field: self) }
}

extension CraftedTextField {
    /// An international name without restrictions on script or punctuation.
    public static func name(text: Binding<String>) -> Self { Self(.package("name.title"), text, .name) }
    /// Practical email syntax, preserving the user's case.
    public static func email(text: Binding<String>) -> Self {
        Self(.package("email.title"), text, .email, prompt: "name@example.com")
    }
    /// A sign-in secret. Choose newPassword for sign-up checks.
    public static func password(text: Binding<String>) -> Self {
        Self(.package("password.title"), text, .password)
    }
    /// Registration mode. Supply an explicit policy or use the default criteria.
    public static func newPassword(text: Binding<String>, rules: [CraftedRule] = [.password()]) -> Self {
        var result = Self(.package("new.title"), text, .newPassword)
        result.initialRules = rules
        return result
    }
    /// Rechecks a touched confirmation whenever its source changes.
    public static func confirm(text: Binding<String>, matching original: String) -> Self {
        Self(.package("confirm.title"), text, .confirm(original))
    }
    /// A single native code input. Completion never submits implicitly.
    public static func otp(text: Binding<String>, length: Int = 6, onComplete: (@MainActor () -> Void)? = nil)
        -> Self
    {
        var result = Self(.package("otp.title"), text, .otp(length, false))
        result.completion = onComplete
        return result
    }
    /// Mask code digits and disable reveal and undo.
    public static func pin(text: Binding<String>, length: Int = 4, onComplete: (@MainActor () -> Void)? = nil)
        -> Self
    {
        var result = Self(.package("pin.title"), text, .otp(length, true))
        result.completion = onComplete
        return result
    }
    /// Editable raw decimal with an ISO currency prefix.
    public static func amount(
        text: Binding<String>, currency: String, minimum: Decimal? = 0, maximum: Decimal? = nil,
        fractionDigits: Int? = nil
    ) -> Self {
        Self(
            .package("amount.title"), text,
            .amount(
                .init(currency: currency, minimum: minimum, maximum: maximum, fractionDigits: fractionDigits)))
    }
    /// Default: country picker and grouped national digits. Explicit prefix/digits preserve fixed-prefix behavior.
    /// Set countrySelection to false for the original unrestricted international-number input.
    public static func phone(
        text: Binding<String>, prefix: String? = nil, digits: Int? = nil, countrySelection: Bool = true
    ) -> Self {
        var result = Self(.package("phone.title"), text, .phone(prefix, digits))
        if countrySelection && prefix == nil && digits == nil {
            result.phoneCountries = CraftedPhoneCountry.common
        }
        return result
    }
    /// Host-owned country selection and national digits, with customizable country metadata.
    public static func phone(
        text: Binding<String>, country: Binding<CraftedPhoneCountry>,
        countries: [CraftedPhoneCountry] = CraftedPhoneCountry.common
    ) -> Self {
        var result = Self(.package("phone.title"), text, .phone(nil, nil))
        result.phoneCountries = countries.isEmpty ? [country.wrappedValue] : countries
        result.phoneCountry = country
        return result
    }
    /// An HTTP or HTTPS address with a host.
    public static func url(text: Binding<String>) -> Self {
        Self(.package("url.title"), text, .url, prompt: "https://")
    }
    /// Debounced query delivery. The callback should honor task cancellation before committing results.
    public static func search(text: Binding<String>, onSearch: (@Sendable (String) async -> Void)? = nil)
        -> Self
    {
        var result = Self(.package("search.title"), text, .search)
        result.search = onSearch
        return result
    }
    /// A vertical native editor with an explicit Done action.
    public static func multiline(text: Binding<String>, lines: ClosedRange<Int> = 2...5) -> Self {
        Self(.package("notes.title"), text, .notes(lines))
    }
    /// Username with an optional asynchronous availability provider.
    public static func username(text: Binding<String>, check: RemoteCheck? = nil) -> Self {
        var result = Self(.package("username.title"), text, .username)
        if let check {
            result.initialRules = [
                .async("availability") { value in await check(value).map(CraftedText.verbatim) }
            ]
        }
        return result
    }
}
