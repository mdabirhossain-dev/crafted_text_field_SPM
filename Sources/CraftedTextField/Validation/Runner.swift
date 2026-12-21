import Foundation

struct RuleSet: Sendable {
    var rules: [CraftedRule] = []
    var required = false
    var password = false

    var signature: [String] { rules.map { $0.id + "|" + $0.revision + "|" + String(describing: $0.severity) } }
    var dependencies: [String] { rules.compactMap(\.dependency) }
    var isRequired: Bool { required || rules.contains { if case .required = $0.kind { true } else { false } } }

    private func failure(_ id: String) -> CraftedStatus {
        .issue(.init(id: id, message: .package(id)))
    }

    // Swift 6 nonisolated async work leaves the UI actor.
    func evaluate(
        _ value: String, debounce: Bool = false, timing: Timing = Timing(),
        pending: @Sendable () async -> Void = {}
    ) async throws -> CraftedStatus {
        try Task.checkCancellation()
        let empty = password ? value.isEmpty : value.allSatisfy(\.isWhitespace)
        if empty && isRequired { return failure("required") }
        for rule in rules {
            switch rule.kind {
            case .configuration: return failure("configuration")
            case .pattern(let expression) where expression.compiled == nil: return failure("configuration")
            default: break
            }
        }
        if empty { return .neutral }
        var warning: CraftedIssue?
        var remote: [CraftedRule] = []
        for rule in rules {
            try Task.checkCancellation()
            let message: CraftedText?
            switch rule.kind {
            case .local(let check): message = check(value)
            case .pattern(let expression): message = expression.failure(value)
            case .remote:
                remote.append(rule)
                continue
            default: continue
            }
            if let message {
                let issue = CraftedIssue(id: rule.id, severity: rule.severity, message: message)
                if rule.severity == .error { return .issue(issue) }
                if warning == nil { warning = issue }
            }
        }
        if !remote.isEmpty {
            if debounce { try await timing.sleep(.milliseconds(350)) }
            try Task.checkCancellation()
            await pending()
            for rule in remote {
                try Task.checkCancellation()
                guard case .remote(let check) = rule.kind else { continue }
                do {
                    if let message = try await check(value) {
                        let issue = CraftedIssue(id: rule.id, severity: rule.severity, message: message)
                        if rule.severity == .error { return .issue(issue) }
                        if warning == nil { warning = issue }
                    }
                } catch is CancellationError { throw CancellationError() } catch {
                    try Task.checkCancellation()
                    return failure("unavailable")
                }
            }
        }
        try Task.checkCancellation()
        return warning.map(CraftedStatus.issue) ?? .valid
    }
}

/// A ticket remains unique even if ID, configuration and draft all return to a prior value.
@MainActor final class ValidationEngine: ObservableObject {
    @Published private(set) var status: CraftedStatus = .neutral
    private(set) var generation: UInt64 = 0
    private var callback: (@MainActor (CraftedStatus) -> Void)?
    private var task: Task<Bool, Never>?
    private var progress: Task<Void, Never>?
    private let timing: Timing
    private var patterns: [String: Pattern] = [:]
    init(timing: Timing = Timing()) { self.timing = timing }

    func cancel(reset: Bool = true) {
        callback = nil
        generation &+= 1
        task?.cancel()
        progress?.cancel()
        task = nil
        progress = nil
        if reset || status == .checking { status = .neutral }
    }

    private func showProgress(_ ticket: UInt64) {
        guard generation == ticket else { return }
        progress = Task { [weak self, timing] in
            do { try await timing.sleep(.milliseconds(150)) } catch { return }
            guard !Task.isCancelled, self?.generation == ticket else { return }
            self?.status = .checking
        }
    }

    @discardableResult
    func start(
        _ value: String, rules: RuleSet, debounce: Bool = false,
        completion: @escaping @MainActor (CraftedStatus) -> Void = { _ in }
    ) -> Task<Bool, Never> {
        cancel()
        callback = completion
        let ticket = generation
        var adjusted = rules
        var active: [String: Pattern] = [:]
        for index in adjusted.rules.indices {
            let rule = adjusted.rules[index]
            if case .pattern(let expression) = rule.kind {
                if let cached = patterns[expression.source], cached.message == expression.message {
                    adjusted.rules[index] = rule.reusing(cached)
                    active[expression.source] = cached
                } else {
                    active[expression.source] = expression
                }
            }
        }
        patterns = active
        let operation = Task { [weak self, timing, adjusted] in
            do {
                let result = try await adjusted.evaluate(value, debounce: debounce, timing: timing) {
                    [weak self] in
                    await self?.showProgress(ticket)
                }
                guard !Task.isCancelled, let self, self.generation == ticket else { return false }
                self.progress?.cancel()
                self.status = result
                self.task = nil
                let completed = self.callback
                self.callback = nil
                completed?(result)
                return !result.blocking
            } catch {
                if let self, self.generation == ticket { self.cancel() }
                return false
            }
        }
        task = operation
        return operation
    }
    deinit {
        task?.cancel()
        progress?.cancel()
    }
}
