import SwiftUI

/// Non-rendering history. Retains no initial value when protection is enabled.
@MainActor final class EditHistory: ObservableObject {
    let token = UUID()
    var initial: String?
    var lastWrite: Int?
    var sourceLocale: Locale?
    var limitBase: String?
    var searchTask: Task<Void, Never>?
    var revision: UInt64 = 0
    var touched = false
    var armed = false
    var lastAnnouncement: UInt64?
    var active = false
    var completed: UInt64?
    var passwordSatisfied = false
    var suppressBlur = false
    var lastAmount:
        (draft: String, source: Locale, destination: Locale, policy: CraftedAmount, formatted: String)?
    func format(_ raw: String, using policy: CraftedAmount, locale: Locale) -> String {
        let source = sourceLocale ?? locale
        if let cache = lastAmount, cache.draft == raw, cache.source == source, cache.destination == locale,
            cache.policy == policy
        {
            return cache.formatted
        }
        let result = policy.display(raw, from: source, in: locale)
        lastAmount = (raw, source, locale, policy, result)
        return result
    }
    func cancel() {
        searchTask?.cancel()
        searchTask = nil
    }
    deinit { searchTask?.cancel() }
}

struct PolicyKey: Equatable {
    let preset: Preset
    let rules: [String]
    let dependencies: [String]
    let limit: CraftedLimit
    let required: Bool
    let eligible: Bool
    let sensitive: Bool
    let id: String
    let order: Int?
    let trigger: ValidationTrigger
}

extension FieldView {
    var kind: Preset { field.preset }
    var id: String { config.id ?? history.token.uuidString }
    var protected: Bool { kind.protected || config.sensitive == true }
    var eligible: Bool { enabled && config.readOnly != true }
    var limit: CraftedLimit { config.limit ?? field.initialLimit }
    var trigger: ValidationTrigger { config.validation ?? .onBlur }
    var value: String { field.text }
    var message: CraftedMessage? { config.message ?? nil }
    var activeError: CraftedText? {
        if let external { return external }
        if case .error(let text) = message, !dismissed { return text }
        return nil
    }
    var status: CraftedStatus {
        guard eligible else { return .neutral }
        if let activeError { return .issue(.init(id: "external", message: activeError)) }
        if configurationError { return .issue(.init(id: "configuration", message: .package("configuration"))) }
        if engine.status != .neutral && engine.status != .valid { return engine.status }
        if case .advisory(let warning) = message {
            return .issue(.init(id: "advisory", severity: .warning, message: warning))
        }
        if case .success = message { return .valid }
        return engine.status
    }
    var configurationError: Bool {
        if let n = limit.count, n <= 0 { return true }
        if let length = kind.code, !(4...8).contains(length) || (limit.count ?? length) < length { return true }
        if let amount = kind.amount, !amount.valid { return true }
        if let lines = kind.lines, lines.lowerBound < 1 { return true }
        if case .phone(_, let count?) = kind, count < 1 { return true }
        return false
    }
    var required: Bool {
        let legacy = field.legacy.map { $0 != .none && $0 != .search } ?? false
        return (config.required ?? legacy)
            || config.rules.contains { if case .required = $0.kind { true } else { false } }
    }
    var policy: PolicyKey {
        let custom = RuleSet(rules: field.initialRules + config.rules)
        return PolicyKey(
            preset: kind, rules: custom.signature + [String(config.replace)], dependencies: custom.dependencies,
            limit: limit, required: required, eligible: eligible, sensitive: protected, id: id,
            order: config.order, trigger: trigger)
    }
    var rules: RuleSet {
        var list: [CraftedRule] = []
        if configurationError { list.append(.configuration) }
        if let length = kind.code {
            list += [.digits(ascii: true), .exact(length)]
        }
        if let policy = kind.amount { list.append(.currency(policy, locale: history.sourceLocale ?? locale)) }
        if let n = limit.count { list.append(.maximum(n)) }
        if !config.replace {
            if kind != .newPassword || field.legacy != nil { list += kind.rules }
            if field.legacy == .name { list.append(.minimum(2)) }
            list += field.initialRules
        }
        list += config.rules
        return RuleSet(rules: list, required: required, password: kind.password)
    }
    func localized(_ text: CraftedText) -> String { text.resolve(locale, overrides: config.theme.strings) }
    func word(_ key: String) -> String { localized(.package(key)) }
    var label: String { localized(field.title) }
    var explanation: String {
        if case .success(let success) = message, status == .valid { return localized(success) }
        if let issue = status.message { return localized(issue) }
        if undo.available { return word("cleared") }
        if config.readOnly == true { return word("readonly") }
        return (config.helper ?? nil).map(localized) ?? ""
    }
    var selectedCountry: CraftedPhoneCountry? {
        guard !field.phoneCountries.isEmpty else { return nil }
        return field.phoneCountry?.wrappedValue ?? localCountry
            ?? CraftedPhoneCountry.preferred(in: locale, from: field.phoneCountries)
    }
    func setCountry(_ country: CraftedPhoneCountry) {
        if let binding = field.phoneCountry { binding.wrappedValue = country } else { localCountry = country }
        discardSelection()
    }
    var display: String {
        if let country = selectedCountry { return country.formatted(value) }
        if let amount = kind.amount {
            return protected ? value : history.format(value, using: amount, locale: locale)
        }
        if case .phone(let prefix?, let digits?) = kind, value.count == digits {
            let breaks = prefix == "+880" ? [4, 7] : [3, 6]
            return value.enumerated().map { (breaks.contains($0.offset) ? " " : "") + String($0.element) }
                .joined()
        }
        return value
    }
    func event(_ kind: CraftedEvent.Kind) {
        config.events?(CraftedEvent(id: id, kind: kind, revision: history.revision))
    }
    func cue(_ cue: CraftedCue) {
        guard enabled, history.active else { return }
        if pulse.fire(cue, mode: config.haptics ?? .off) { config.feedback?(cue) }
    }
}
