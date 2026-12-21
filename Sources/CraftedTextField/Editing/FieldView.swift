import SwiftUI

struct FieldView: View {
    @Environment(\.colorScheme) var scheme
    @Environment(\.layoutDirection) var direction
    @Environment(\.accessibilityReduceTransparency) var opaque
    @Environment(\.colorSchemeContrast) var contrast
    @Environment(\.font) var hostFont
    @State var hovering = false
    let field: CraftedTextField
    @Environment(\.crafted) var config
    @Environment(\.locale) var locale
    @Environment(\.isEnabled) var enabled
    @Environment(\.scenePhase) var scene
    @Environment(\.formScope) var form
    @Environment(\.accessibilityReduceMotion) var reduced
    @Environment(\.dynamicTypeSize) var typeSize
    @StateObject var history = EditHistory()
    @StateObject var engine = ValidationEngine()
    @StateObject var undo = UndoBuffer()
    @FocusState var focus: Bool
    @State var revealed = false
    @State var external: CraftedText?
    @State var dismissed = false
    @State var pulse = Pulse()
    @State var shake = 0
    @State var otpEvent = 0
    @State var passwordCompletionRevision: UInt64?
    @State var localCountry: CraftedPhoneCountry?
    @State var countryPickerOpen = false
    @ScaledMetric(relativeTo: .subheadline) var labelHeight: CGFloat = 20
    @State var width: CGFloat = 358
    #if !os(tvOS) && !os(watchOS)
        @State var selection: TextSelection?
    #endif

    var body: some View {
        lifecycle
            .preference(key: OrderKey.self, value: eligible ? [history.token] : [])
            .id(id)
            .onAppear { mount() }
            .onDisappear { unmount() }
            .onChange(of: scene) { _, state in
                if state != .active {
                    deactivate()
                } else {
                    history.active = true
                    register()
                }
            }
            .onChange(of: config.focus?.active()) { _, active in
                if let active, focus != active { focus = eligible && active }
            }
            .onChange(of: config.secureStyle) { _, value in
                if value == .concealed { revealed = false }
            }
            .onChange(of: config.reveal) { _, value in
                if value == false { revealed = false }
            }
            .onChange(of: field.attempt) { _, _ in if eligible { validate(.explicit) } }
            .onChange(of: message) { _, _ in
                dismissed = false
                form?.invalidate()
                engine.cancel()
                register()
            }
            .onChange(of: policy) { old, new in
                engine.cancel()
                undo.discard()
                history.cancel()
                history.revision &+= 1
                if old.id != new.id {
                    external = nil
                    dismissed = false
                    history.armed = false
                    history.touched = false
                }
                if protected {
                    history.initial = nil
                    history.limitBase = nil
                    history.lastAmount = nil
                }
                if !eligible {
                    focus = false
                    revealed = false
                    countryPickerOpen = false
                    config.focus?.change(false)
                }
                register()
                if eligible
                    && (history.armed
                        || (history.touched
                            && (old.dependencies != new.dependencies || old.preset != new.preset)))
                {
                    validate(.passive)
                }
            }
            .fieldFeedback(config.feedback == nil ? pulse : Pulse())
    }

    private var lifecycle: some View {
        layout
            .onGeometryChange(for: CGFloat.self) { proxy in
                proxy.size.width
            } action: { next in
                if next > 0 { width = next }
            }
            .onChange(of: focus) { _, active in focusChanged(active) }
            .onChange(of: locale) { _, _ in register() }
            .onChange(of: value) { _, new in
                if history.lastWrite == new.hashValue {
                    history.lastWrite = nil
                    return
                }
                history.lastWrite = nil
                passwordCompletionRevision = nil
                history.passwordSatisfied = false
                discardSelection()
                undo.discard()
                history.cancel()
                history.limitBase = nil
                history.sourceLocale = focus ? history.sourceLocale : locale
                history.revision &+= 1
                external = nil
                dismissed = true
                engine.cancel()
                form?.invalidate()
                if eligible && history.armed && trigger != .manual { validate(.passive) }
            }
            .onChange(of: status, initial: true) { _, result in
                config.status?(result)
                switch result {
                case .valid: event(.valid)
                case .issue(let issue) where issue.severity == .error: event(.invalid)
                case .checking: event(.checking)
                default: break
                }
            }
    }

    func mount() {
        history.active = true
        if !protected && history.initial == nil { history.initial = value }
        if history.sourceLocale == nil { history.sourceLocale = locale }
        register()
        if eligible && config.focus?.active() == true { focus = true }
        if field.attempt > 0 && eligible { validate(.explicit) }
    }
    func deactivate() {
        history.active = false
        history.lastAmount = nil
        history.cancel()
        history.limitBase = nil
        undo.discard()
        engine.cancel(reset: false)
        revealed = false
        countryPickerOpen = false
        form?.invalidate()
    }
    func unmount() {
        deactivate()
        form?.remove(history.token)
        if let control = config.control, control.token == history.token {
            control.run = nil
            control.reset = nil
            control.request = nil
            control.token = nil
        }
    }
    func register() {
        if let control = config.control {
            control.token = history.token
            control.run = { await validate(.explicit).value }
            control.request = { if eligible { focus = true } }
            control.reset = { reset(false) }
        }
        guard let form else { return }
        guard eligible else {
            form.remove(history.token)
            return
        }
        form.register(
            .init(
                token: history.token, id: id, order: config.order,
                start: { validate(.form) },
                focus: { invalid in
                    if invalid && ShakePolicy.shouldTrigger(status) { shake &+= 1 }
                    focus = true
                }, issue: { status.blocking ? explanation : nil }, reset: reset,
                cancel: {
                    engine.cancel()
                    undo.discard()
                    history.cancel()
                }, revision: { history.revision },
                external: { error in
                    engine.cancel()
                    external = error
                }, prepare: commitLimit))
    }

    func reset(_ restore: Bool) {
        engine.cancel()
        history.cancel()
        undo.discard()
        revealed = false
        history.touched = false
        history.armed = false
        history.passwordSatisfied = false
        passwordCompletionRevision = nil
        history.revision &+= 1
        history.limitBase = nil
        external = nil
        dismissed = true
        if restore {
            history.sourceLocale = locale
            let original = protected ? "" : (history.initial ?? "")
            if value != original {
                discardSelection()
                history.lastWrite = original.hashValue
                field.text = original
            }
        }
        event(.reset)
    }

    func focusChanged(_ active: Bool) {
        guard eligible else {
            focus = false
            config.focus?.change(false)
            return
        }
        config.focus?.change(active)
        if active {
            countryPickerOpen = false
            if let policy = kind.amount, let source = history.sourceLocale, source != locale,
                let amount = policy.parse(value, locale: source)
            {
                let translated = policy.draft(amount, in: locale)
                if translated != value {
                    discardSelection()
                    history.lastWrite = translated.hashValue
                    field.text = translated
                }
            }
            history.sourceLocale = locale
            history.suppressBlur = false
            if case .hard = limit, !protected { history.limitBase = value }
            event(.focus)
        } else {
            revealed = false
            guard history.active else { return }
            commitLimit()
            event(.blur)
            if history.suppressBlur {
                history.suppressBlur = false
                return
            }
            if history.touched && trigger == .onBlur && form?.isSubmitting != true { validate(.blur) }
        }
    }

    func done() {
        history.suppressBlur = true
        focus = false
        if let form { Task { await form.submit() } } else { validate(.explicit) }
    }

    func submit() {
        guard eligible else { return }
        commitLimit()
        if let form { form.next(after: history.token) } else { validate(.explicit) }
    }

    enum Cause { case passive, edit, explicit, blur, form }
    @discardableResult func validate(_ cause: Cause) -> Task<Bool, Never> {
        guard eligible, history.active else { return Task { false } }
        if cause == .explicit || cause == .form {
            undo.discard()
            commitLimit()
        }
        if cause != .edit && cause != .passive { history.armed = true }
        if activeError != nil || configurationError {
            finish(status, cause: cause)
            return Task { false }
        }
        return engine.start(value, rules: rules, debounce: cause == .edit) { result in
            finish(result, cause: cause)
        }
    }
    func finish(_ result: CraftedStatus, cause: Cause) {
        guard history.active else { return }
        if kind.password {
            if result == .valid && !value.isEmpty && history.touched {
                if (cause == .explicit || cause == .blur || cause == .form || kind == .newPassword)
                    && !history.passwordSatisfied
                {
                    passwordCompletionRevision = history.revision
                    history.passwordSatisfied = true
                }
            } else if result.blocking || value.isEmpty {
                passwordCompletionRevision = nil
                history.passwordSatisfied = false
            }
        }
        if result.blocking { history.armed = true }
        if cause == .explicit {
            if ShakePolicy.shouldTrigger(result) { shake &+= 1 }
            cue(result.blocking ? .error : .success)
        }
        if (cause == .blur || cause == .explicit) && result.blocking
            && history.lastAnnouncement != history.revision,
            let message = result.message
        {
            history.lastAnnouncement = history.revision
            AccessibilityNotification.Announcement(localized(message)).post()
        }
    }

    var caretRange: Range<Int>? {
        #if !os(tvOS) && !os(watchOS)
            let shown = selectedCountry == nil ? value : display
            if let range = EditorSelection.range(selection, in: shown) {
                if selectedCountry != nil {
                    return Digits.convert(String(shown[..<range.lowerBound]))
                        .count..<Digits.convert(String(shown[..<range.upperBound])).count
                }
                return shown.distance(
                    from: shown.startIndex, to: range.lowerBound)..<shown.distance(
                        from: shown.startIndex, to: range.upperBound)
            }
        #endif
        return nil
    }
    func discardSelection() {
        #if !os(tvOS) && !os(watchOS)
            selection = nil
        #endif
    }
    func moveCaret(_ offset: Int, in string: String) {
        #if !os(tvOS) && !os(watchOS)
            guard selectedCountry == nil else { return }
            let index = string.index(string.startIndex, offsetBy: max(0, min(offset, string.count)))
            selection = TextSelection(insertionPoint: index)
        #endif
    }

    func edit(_ proposed: String) {
        guard eligible, proposed != (selectedCountry == nil ? value : display) else { return }
        if let country = selectedCountry {
            editPhone(proposed, country: country)
        } else if let n = kind.code, (4...8).contains(n) {
            let accepted = Replacement.apply(
                old: value, proposed: proposed, limit: n, digits: true, selection: caretRange)
            if proposed != accepted.value { discardSelection() }
            accept(accepted.value)
            if proposed != accepted.value { moveCaret(accepted.caret, in: accepted.value) }
        } else {
            // Keep native composition intact. Ordinary hard limits settle at commit.
            if case .hard(let count) = limit, !protected, count > 0, value.count <= count {
                history.limitBase = value
            }
            accept(proposed)
        }
    }
    // Keep the editable value as national digits, while presenting grouped digits in the native editor.
    @discardableResult
    func editPhone(_ proposed: String, country: CraftedPhoneCountry, digitCaret: Int? = nil)
        -> PhoneEditSnapshot
    {
        let result = NationalPhoneEdit.apply(
            old: value, proposed: proposed, country: country, countries: field.phoneCountries)
        if result.country != country { setCountry(result.country) }
        discardSelection()
        accept(result.digits)
        let count = Digits.convert(proposed).count
        let removed = max(0, count - result.digits.count)
        return PhoneEditSnapshot.make(
            display: result.country.formatted(result.digits),
            digitCaret: max(0, min(result.digits.count, (digitCaret ?? count) - removed)))
    }
    func commitLimit() {
        guard case .hard(let max) = limit, max > 0, kind.code == nil, history.touched, value.count > max,
            let original = history.limitBase
        else { return }
        let accepted = Replacement.apply(old: original, proposed: value, limit: max)
        history.limitBase = accepted.value
        discardSelection()
        accept(accepted.value, validating: false)
        moveCaret(accepted.caret, in: accepted.value)
    }
    func accept(_ new: String, validating: Bool = true) {
        guard new != value else { return }
        engine.cancel()
        undo.discard()
        history.cancel()
        history.lastAmount = nil
        history.lastWrite = new.hashValue
        history.revision &+= 1
        history.touched = true
        external = nil
        dismissed = true
        field.text = new
        passwordCompletionRevision = nil
        if new.isEmpty { history.passwordSatisfied = false }
        form?.invalidate()
        event(.edit)
        if let length = kind.code, (4...8).contains(length), new.count == length, Digits.ascii(new),
            history.completed != history.revision
        {
            history.completed = history.revision
            event(.completion)
            cue(.completed)
            field.completion?()
        }
        if kind.code != nil && !new.isEmpty { otpEvent &+= 1 }
        if let search = field.search {
            history.searchTask = Task {
                do { try await Task.sleep(for: .milliseconds(350)) } catch { return }
                guard !Task.isCancelled else { return }
                await search(new)
            }
        }
        if validating && (trigger == .onChange || (history.armed && trigger != .manual)) {
            validate(.edit)
        }
    }
    func clear() {
        guard eligible, !value.isEmpty else { return }
        let original = value
        let caret = caretRange?.lowerBound ?? value.count
        discardSelection()
        accept("")
        if config.undo != false && !protected {
            undo.store(original, caret: caret, sensitive: false, duration: config.undoDuration ?? .seconds(5))
        }
        event(.clear)
        cue(.cleared)
        focus = true
    }
    func restore() {
        guard eligible, !protected, value.isEmpty, let snapshot = undo.take() else { return }
        discardSelection()
        accept(snapshot.value)
        focus = true
        moveCaret(snapshot.caret, in: snapshot.value)
        event(.undo)
        cue(.undo)
    }
    func toggleReveal() {
        guard eligible, kind.password, config.reveal != false, config.secureStyle != .concealed else { return }
        revealed.toggle()
        event(.reveal)
        cue(.reveal)
        focus = true
    }
}
