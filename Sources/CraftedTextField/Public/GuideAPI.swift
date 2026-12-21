import SwiftUI

/// A type-safe outcome for developer-provided checks.
public enum CraftedVerdict: Sendable {
    /// All applicable checks succeeded.
    case valid
    /// A blocking failure was detected.
    case invalid(CraftedText)
    var message: CraftedText? {
        if case .invalid(let text) = self { return text }
        return nil
    }
}
extension CraftedRule {
    /// Create an ordered local check using an explicit verdict.
    public static func custom(
        id: String, revision: Int = 0, check: @escaping @Sendable (String) -> CraftedVerdict
    ) -> Self {
        .custom(id, revision: revision) { check($0).message }
    }
    /// Inject a cancellation-aware check using an explicit verdict.
    public static func async(
        id: String, revision: Int = 0, check: @escaping @Sendable (String) async throws -> CraftedVerdict
    ) -> Self {
        .async(id, revision: revision) { try await check($0).message }
    }
}
/// Controls whether overlong content is rejected at commit or marked invalid.
public enum CraftedLimitMode: Sendable {
    /// Keep the whole draft and report an excess at validation.
    case soft
    /// Restrict the inserted part of a replacement at commit when safe.
    case hard
}
extension View {
    /// Limit Characters without splitting a composed glyph.
    public func craftedLimit(_ length: Int, mode: CraftedLimitMode = .soft, showsCounter: Bool = true)
        -> some View
    {
        craftedLimit(mode == .soft ? .soft(length) : .hard(length), counter: showsCounter)
    }
    /// Wrap the opaque row in a client decoration. Place configuration.content exactly once.
    public func craftedFieldStyle<Style: CraftedFieldStyle>(_ style: Style) -> some View { craftedStyle(style) }
}

/// Stable programmatic interface for an eager form.
public typealias CraftedFormController = CraftedFormControl
/// Ordered, localized blocking issues from one validation snapshot.
public struct CraftedFormReport: Sendable {
    /// A localized blocking message for one participating revision.
    public struct Failure: Sendable {
        /// Stable identifier for routing this result.
        public let id: String
        /// Input or policy generation associated with this result.
        public let revision: UInt64
        /// Human-readable feedback associated with the issue.
        public let message: String
    }
    /// Whether all checks for this attempt finished successfully.
    public let accepted: Bool
    /// Blocking messages in logical traversal order.
    public let issues: [Failure]
}
extension CraftedFormControl {
    /// Validate mounted controls and return failures in traversal order.
    public func validateReport() async -> CraftedFormReport {
        let ok = await validate()
        return .init(
            accepted: ok,
            issues: ordered.compactMap { field in
                guard let text = field.issue() else { return nil }
                return .init(id: field.id, revision: field.revision(), message: text)
            })
    }
    /// Revision for a request sent by the host, or nil when the field is unmounted.
    public func revision(for id: String) -> UInt64? { ordered.first(where: { $0.id == id })?.revision() }
    /// Apply or remove an external error only for the matching revision.
    @discardableResult public func setError(_ message: CraftedText?, for id: String, revision: UInt64) -> Bool {
        guard !hasDuplicateIDs, let member = ordered.first(where: { $0.id == id }),
            member.revision() == revision
        else { return false }
        invalidate()
        member.external(message)
        return true
    }
}
