import Foundation

struct Timing: Sendable {
    var sleep: @Sendable (Duration) async throws -> Void = { try await Task.sleep(for: $0) }
    var now: @Sendable () -> Duration = {
        .seconds(ProcessInfo.processInfo.systemUptime)
    }
}

@MainActor
final class UndoBuffer: ObservableObject {
    struct Snapshot: Equatable {
        let value: String
        let caret: Int
    }
    @Published private(set) var available = false
    private var entry: Snapshot?
    private var deadline = Duration.zero
    private var timer: Task<Void, Never>?
    private let timing: Timing
    init(timing: Timing = Timing()) { self.timing = timing }

    func store(_ value: String, caret: Int, sensitive: Bool, duration: Duration = .seconds(5)) {
        discard()
        guard !sensitive, !value.isEmpty, duration > .zero else { return }
        let interval = min(.seconds(5), duration)
        deadline = timing.now() + interval
        entry = Snapshot(value: value, caret: max(0, min(value.count, caret)))
        available = true
        timer = Task { [weak self, timing] in
            do { try await timing.sleep(interval) } catch { return }
            if !Task.isCancelled { self?.discard() }
        }
    }

    func take() -> Snapshot? {
        defer { discard() }
        return timing.now() < deadline ? entry : nil
    }

    func discard() {
        timer?.cancel()
        timer = nil
        entry = nil
        if available { available = false }
    }
    deinit { timer?.cancel() }
}
