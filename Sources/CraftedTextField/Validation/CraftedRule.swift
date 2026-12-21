import Foundation
import Synchronization

/// Warnings survive a successful pass. Errors block submission.
public enum CraftedSeverity: Sendable, Equatable {
    /// Advisory feedback that permits submission.
    case warning
    /// Report a blocking issue.
    case error
}

/// A localized issue, independent of the user's draft.
public struct CraftedIssue: Sendable, Equatable {
    /// Stable identifier for routing this result.
    public let id: String
    /// Determines whether the issue blocks submission.
    public let severity: CraftedSeverity
    /// Human-readable feedback associated with the issue.
    public let message: CraftedText
    /// Combine a stable rule ID, severity and localized message.
    public init(id: String, severity: CraftedSeverity = .error, message: CraftedText) {
        self.id = id
        self.severity = severity
        self.message = message
    }
}

/// Validation phase. Pending never represents server approval.
public enum CraftedStatus: Sendable, Equatable {
    /// No current validation feedback.
    case neutral
    /// A remote check is still running after the display delay.
    case checking
    /// All applicable checks succeeded.
    case valid
    /// Validation produced a blocking error or advisory.
    case issue(CraftedIssue)
    /// Whether this state prevents a successful submission.
    public var blocking: Bool {
        if case .issue(let issue) = self { return issue.severity == .error }
        return self == .checking
    }
    var message: CraftedText? {
        switch self {
        case .issue(let issue): issue.message
        case .checking: .package("status.checking")
        case .valid: .package("status.valid")
        case .neutral: nil
        }
    }
}

/// Ordered, value-only validation. Use stable IDs and change the revision when captured policy changes.
public struct CraftedRule: Sendable {
    /// Choose between whole-string matching and finding a substring.
    public enum Match: Sendable {
        /// Require the expression to match the entire string.
        case whole
        /// Accept a matching substring.
        case contains
    }
    /// Local validation returning a message on failure.
    public typealias Check = @Sendable (String) -> CraftedText?
    /// Cancellation-aware asynchronous check returning a message on failure.
    public typealias AsyncCheck = @Sendable (String) async throws -> CraftedText?
    enum Kind: Sendable {
        case required, configuration
        case local(Check)
        case pattern(Pattern)
        case remote(AsyncCheck)
    }
    let kind: Kind
    /// Stable identifier for routing this result.
    public let id: String
    let severity: CraftedSeverity
    let revision: String
    var dependency: String?
    private init(_ id: String, _ kind: Kind, _ severity: CraftedSeverity = .error, _ revision: String = "") {
        self.id = id
        self.kind = kind
        self.severity = severity
        self.revision = revision
    }
    static var configuration: Self { Self("configuration", .configuration) }
    /// Require a nonempty value before running format checks.
    public static var required: Self { Self("required", .required) }

    /// Runs a short deterministic check. Return nil for acceptance.
    public static func custom(
        _ id: String, severity: CraftedSeverity = .error, revision: Int = 0, check: @escaping Check
    ) -> Self {
        Self(id, .local(check), severity, String(revision))
    }
    /// Runs after local checks. Throwing a non-cancellation error produces a retryable failure.
    public static func async(
        _ id: String, severity: CraftedSeverity = .error, revision: Int = 0, check: @escaping AsyncCheck
    ) -> Self {
        Self(id, .remote(check), severity, String(revision))
    }
    private static func rule(
        _ id: String, _ args: [Int] = [], _ predicate: @escaping @Sendable (String) -> Bool
    ) -> Self {
        Self(id, .local { predicate($0) ? nil : .package(id, args) }, .error, args.description)
    }
    /// Require at least this many Swift Characters.
    public static func minimum(_ n: Int) -> Self {
        n > 0 ? rule("minimum", [n]) { $0.count >= n } : .configuration
    }
    /// Allow at most this many Swift Characters.
    public static func maximum(_ n: Int) -> Self {
        n > 0 ? rule("maximum", [n]) { $0.count <= n } : .configuration
    }
    /// Require exactly this many Swift Characters.
    public static func exact(_ n: Int) -> Self { n > 0 ? rule("exact", [n]) { $0.count == n } : .configuration }
    /// Accept a closed range of character counts.
    public static func length(_ range: ClosedRange<Int>) -> Self {
        range.lowerBound > 0
            ? rule("length", [range.lowerBound, range.upperBound]) { range.contains($0.count) } : .configuration
    }
    /// Check practical address syntax without claiming deliverability.
    public static var email: Self { rule("email.invalid") { EmailSyntax.accepts($0) } }
    /// Accept Unicode decimal digits or restrict to ASCII.
    public static func digits(ascii: Bool = false) -> Self {
        Self(
            "digits",
            .local { value in
                let valid =
                    ascii
                    ? Digits.ascii(value)
                    : value.unicodeScalars.allSatisfy { $0.properties.generalCategory == .decimalNumber }
                return valid ? nil : .package("digits")
            }, .error, String(ascii))
    }
    /// Accept letters and decimal digits from international scripts.
    public static var alphanumeric: Self {
        rule("alphanumeric") { value in
            value.allSatisfy { ch in
                ch.isLetter
                    || (ch.unicodeScalars.count == 1
                        && ch.unicodeScalars.first?.properties.generalCategory == .decimalNumber)
            }
        }
    }
    /// Accept a leading plus, permitted separators and 7 to 15 digits.
    public static var phone: Self {
        rule("phone.invalid") { value in
            let number = value.filter { !" ()-".contains($0) }
            let digits = number.dropFirst(number.hasPrefix("+") ? 1 : 0)
            return (7...15).contains(digits.count)
                && digits.unicodeScalars.allSatisfy { $0.properties.generalCategory == .decimalNumber }
        }
    }
    /// Require an HTTP or HTTPS scheme and a host.
    public static var url: Self {
        rule("url.invalid") { value in
            guard !value.contains(where: \.isWhitespace), let url = URLComponents(string: value),
                let scheme = url.scheme?.lowercased(), ["https", "http"].contains(scheme), let host = url.host
            else { return false }
            return !host.isEmpty && !host.contains("..") && url.url != nil
        }
    }
    /// Check an exact decimal against the given locale and inclusive range.
    public static func numeric(_ range: ClosedRange<Decimal>, locale: Locale = .current) -> Self {
        let policy = CraftedAmount(
            currency: "USD", minimum: range.lowerBound, maximum: range.upperBound, fractionDigits: 38)
        return Self(
            "numeric", .local { policy.parse($0, locale: locale) == nil ? .package("numeric") : nil }, .error,
            "\(range)\(locale.identifier)")
    }
    /// Apply the amount policy to a committed string.
    public static func currency(_ policy: CraftedAmount, locale: Locale = .current) -> Self {
        guard policy.valid else { return .configuration }
        return Self(
            "currency",
            .local {
                policy.parse($0, locale: locale) == nil
                    ? .package("amount.invalid", [policy.fractionDigits]) : nil
            }, .error, "\(policy)\(locale.identifier)")
    }
    /// Compare exactly and recheck touched dependents when the reference changes.
    public static func equals(_ original: String) -> Self {
        var rule = rule("mismatch") { $0 == original }
        rule.dependency = original
        return rule
    }
    /// Explicit registration criteria with configurable length and character classes.
    public static func password(
        minimum: Int = 8, uppercase: Bool = true, number: Bool = true, symbol: Bool = false
    ) -> Self {
        guard minimum > 0 else { return .configuration }
        return Self(
            "password",
            .local { value in
                if value.count < minimum { return .package("minimum", [minimum]) }
                if uppercase && !value.contains(where: \.isUppercase) { return .package("uppercase") }
                if number && !value.contains(where: \.isNumber) { return .package("number") }
                if symbol && !value.contains(where: { $0.isSymbol || $0.isPunctuation }) {
                    return .package("symbol")
                }
                return nil
            }, .error, "\(minimum)\(uppercase)\(number)\(symbol)")
    }
    /// Trusted developer expressions only. Matches at most 4096 UTF-16 units off the main actor.
    public static func regex(
        _ pattern: String, message: CraftedText = .package("pattern"), mode: Match = .whole
    ) -> Self {
        guard pattern.utf8.count <= 1024 else { return .configuration }
        let source = mode == .whole ? "\\A(?:\(pattern))\\z" : pattern
        return Self("regex", .pattern(Pattern(source, message)), .error, source)
    }
}

/// Lazily compiles once per retained policy. No global cache.
final class Pattern: Sendable {
    let source: String
    let message: CraftedText
    private let storage = Mutex<NSRegularExpression??>(nil)
    init(_ source: String, _ message: CraftedText) {
        self.source = source
        self.message = message
    }
    var compiled: NSRegularExpression? {
        storage.withLock { item in
            if let cached = item { return cached }
            let regex = try? NSRegularExpression(pattern: source)
            item = .some(regex)
            return regex
        }
    }
    func failure(_ value: String) -> CraftedText? {
        guard let regex = compiled else { return .package("configuration") }
        guard value.utf16.count <= 4096 else { return .package("maximum", [4096]) }
        return regex.firstMatch(in: value, range: NSRange(value.startIndex..., in: value)) == nil
            ? message : nil
    }
}

extension CraftedRule {
    func reusing(_ expression: Pattern) -> Self { Self(id, .pattern(expression), severity, revision) }
}
