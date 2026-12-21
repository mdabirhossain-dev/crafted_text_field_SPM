import SwiftUI

/// Coordinates only mounted controls. Host data stays in the original bindings.
@MainActor public final class CraftedFormControl: ObservableObject {
    struct Member {
        let token: UUID
        let id: String
        let order: Int?
        let start: @MainActor () -> Task<Bool, Never>
        let focus: @MainActor (Bool) -> Void
        let issue: @MainActor () -> String?
        let reset: @MainActor (Bool) -> Void
        let cancel: @MainActor () -> Void
        var revision: @MainActor () -> UInt64 = { 0 }
        var external: @MainActor (CraftedText?) -> Void = { _ in }
        var prepare: @MainActor () -> Void = {}
    }
    var members: [UUID: Member] = [:]
    private var insertion: [UUID] = []
    var sequence: [UUID] = [] {
        didSet { if oldValue != sequence { invalidate() } }
    }
    private var version: UInt64 = 0
    private var attempt: UUID?
    private var runningAction = false
    private var pending: [Task<Bool, Never>] = []
    /// True while the current checks or submission callback are running.
    @Published public private(set) var isSubmitting = false
    /// A collision among mounted field identifiers prevents submission.
    @Published public private(set) var hasDuplicateIDs = false
    @Published var pulse = Pulse()
    var scroll: ((String) -> Void)?
    var announce: ((String, Int) -> Void)?
    var feedback: ((CraftedCue) -> Void)?
    var action: (@MainActor () async -> Void)?
    var submitID: UUID?
    /// Create an independent scope for mounted fields.
    public init() {}

    var ordered: [Member] {
        let declared = Set(sequence)
        let keys = sequence + insertion.filter { !declared.contains($0) }
        return keys.compactMap { members[$0] }.enumerated().sorted { a, b in
            let left = a.element.order ?? a.offset
            let right = b.element.order ?? b.offset
            return left == right ? a.offset < b.offset : left < right
        }.map(\.element)
    }

    func register(_ member: Member) {
        if members[member.token] == nil { insertion.append(member.token) }
        members[member.token] = member
        membershipChanged()
    }
    func remove(_ token: UUID) {
        guard let member = members.removeValue(forKey: token) else { return }
        member.cancel()
        insertion.removeAll { $0 == token }
        membershipChanged()
    }
    private func membershipChanged() {
        let duplicates = Set(members.values.map(\.id)).count != members.count
        if hasDuplicateIDs != duplicates { hasDuplicateIDs = duplicates }
        invalidate()
    }
    func invalidate() {
        version &+= 1
        if runningAction { return }
        for task in pending { task.cancel() }
        pending.removeAll()
        attempt = nil
        if isSubmitting { isSubmitting = false }
    }
    func next(after token: UUID) {
        let list = ordered
        guard let index = list.firstIndex(where: { $0.token == token }) else { return }
        if index + 1 < list.count {
            let next = list[index + 1]
            scroll?(next.id)
            next.focus(false)
        } else {
            Task { await submit() }
        }
    }
    /// Validate every mounted editor. An invalidated attempt returns false without feedback.
    @discardableResult public func validate() async -> Bool { await perform(nil) }
    /// Validate and invoke the mounted submit action at most once.
    @discardableResult public func submit() async -> Bool { await perform(action) }
    @discardableResult func perform(_ action: (@MainActor () async -> Void)?) async -> Bool {
        guard !isSubmitting, !members.isEmpty, !hasDuplicateIDs else { return false }
        // Settle committed replacements before capturing the submission generation.
        for member in ordered { member.prepare() }
        let ticket = UUID()
        isSubmitting = true
        attempt = ticket
        defer {
            if attempt == ticket {
                pending.removeAll()
                runningAction = false
                isSubmitting = false
                attempt = nil
            }
        }
        let list = ordered
        let generation = version
        let tasks = list.map { $0.start() }
        pending = tasks
        var accepted = true
        for operation in tasks {
            if !(await operation.value) { accepted = false }
            guard generation == version, attempt == ticket, !Task.isCancelled else { return false }
        }
        let errors = list.filter { $0.issue() != nil }
        if let first = errors.first {
            guard await focus(first, shake: true, generation: generation), !Task.isCancelled else {
                return false
            }
            feedback?(.error)
            if let message = first.issue() { announce?(message, errors.count) }
            return false
        }
        guard accepted else { return false }
        runningAction = true
        feedback?(.success)
        await action?()
        return true
    }
    private func focus(_ member: Member, shake: Bool, generation: UInt64) async -> Bool {
        scroll?(member.id)
        await Task.yield()
        guard version == generation, !Task.isCancelled, members[member.token] != nil else { return false }
        member.focus(shake)
        return true
    }
    /// Scroll to and focus the earliest visible blocking issue.
    public func focusFirstInvalid() async {
        guard let member = ordered.first(where: { $0.issue() != nil }) else { return }
        _ = await focus(member, shake: false, generation: version)
    }
    /// Clear feedback, validation tasks and undo history while preserving drafts.
    public func resetValidation() { reset(false) }
    /// Restore original ordinary drafts and clear all sensitive values.
    public func resetToInitialValues() { reset(true) }
    private func reset(_ restore: Bool) {
        invalidate()
        for member in ordered { member.reset(restore) }
    }
}

struct OrderKey: PreferenceKey {
    static let defaultValue: [UUID] = []
    static func reduce(value: inout [UUID], nextValue: () -> [UUID]) { value += nextValue() }
}
private struct FormKey: EnvironmentKey {
    static let defaultValue: CraftedFormControl? = nil
}
extension EnvironmentValues {
    var formScope: CraftedFormControl? {
        get { self[FormKey.self] }
        set { self[FormKey.self] = newValue }
    }
}
