import SwiftUI

/// Matching mode for local, host-supplied autocomplete items.
public enum CraftedSuggestionMatch: String, CaseIterable, Sendable {
    case contains, prefix
}

/// A searchable combo box. The host owns the text and the available choices.
/// Choosing a suggestion writes the same binding and calls onSelect once.
public struct CraftedComboBox: View {
    @Binding private var text: String
    @State private var open = false
    @State private var measuredHeight: CGFloat = 0
    @State private var control = CraftedFieldControl()
    @FocusState private var focused: Bool
    @Environment(\.crafted) private var config
    @Environment(\.isEnabled) private var enabled
    @Environment(\.colorScheme) private var scheme
    @Environment(\.locale) private var locale
    @Environment(\.accessibilityReduceMotion) private var reduced

    private let title: String
    private let prompt: String
    private let options: [String]
    private let match: CraftedSuggestionMatch
    private let limit: Int
    private let onSelect: (@MainActor (String) -> Void)?

    public init(
        _ title: String, text: Binding<String>, options: [String], prompt: String = "Choose or type",
        match: CraftedSuggestionMatch = .contains, maximumSuggestions: Int = 8,
        onSelect: (@MainActor (String) -> Void)? = nil
    ) {
        self.title = title
        _text = text
        self.options = options
        self.prompt = prompt
        self.match = match
        limit = max(0, maximumSuggestions)
        self.onSelect = onSelect
    }

    private var palette: CraftedPalette { scheme == .dark ? config.theme.dark : config.theme.light }
    private var eligible: Bool { enabled && config.readOnly != true }
    private var presentation: CraftedComboStyle { config.comboStyle ?? .automatic }
    private var dropdown: CraftedComboDropdown {
        let chosen = config.comboDropdown ?? .automatic
        #if os(watchOS)
            // SwiftUI Menu is not available on watchOS; its small screen favors inline suggestions.
            return chosen == .menu || chosen == .automatic ? .inline : chosen
        #else
            return chosen == .automatic ? .floating : chosen
        #endif
    }
    private var animation: Animation? {
        (config.motion ?? config.theme.motion).animation(reduced: reduced, duration: 0.2)
    }
    private var matches: [String] {
        SuggestionPolicy.matches(text, options: options, mode: match, limit: limit, locale: locale)
    }
    private func word(_ key: String) -> String { CraftedText.package(key).resolve(locale) }

    public var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            CraftedTextField(title, text: $text, prompt: prompt)
                .craftedControl(control)
                .craftedFocused($focused)
                .transformEnvironment(\.crafted) { options in
                    let downstream = options.events
                    options.events = { event in
                        downstream?(event)
                        // A field reports committed native edits even when a platform does not
                        // propagate the wrapper's FocusState. Never reopen on host replacements.
                        switch event.kind {
                        case .focus, .edit: if eligible && dropdown != .menu { open = true }
                        case .blur: open = false
                        default: break
                        }
                    }
                }
                .transformEnvironment(\.crafted) { $0.terminal = Slot { AnyView(dropdownAction) } }
                .onSubmit {
                    if let exact = matches.first(where: { $0.caseInsensitiveCompare(text) == .orderedSame }) {
                        select(exact)
                    } else if matches.count == 1, let first = matches.first {
                        select(first)
                    } else {
                        open = false
                    }
                }
            if eligible && open && dropdown == .inline {
                suggestions.transition(.opacity)
            }
        }
        .overlay(alignment: .topLeading) {
            if floatingOpen {
                GeometryReader { anchor in
                    floatingPanel
                        .frame(width: anchor.size.width)
                        .fixedSize(horizontal: false, vertical: true)
                        .offset(y: anchor.size.height + 5)
                }
                .transition(.opacity)
            }
        }
        .zIndex(floatingOpen ? 1 : 0)
        .preference(key: CraftedFloatingDropdownPreference.self, value: floatingOpen)
        .onChange(of: eligible) { _, value in
            if !value {
                open = false
                focused = false
            }
        }
        .animation(animation, value: open)
        .onChange(of: dropdown) { _, _ in
            open = false
            measuredHeight = 0
        }
        .onChange(of: open) { _, value in if !value { measuredHeight = 0 } }
        .privacySensitive(config.sensitive == true)
    }

    private var floatingOpen: Bool { eligible && open && dropdown == .floating }
    private var floatingHeight: CGFloat {
        if measuredHeight > 0 { return min(224, measuredHeight) }
        // Initial estimate only; the actual content determines the final viewport.
        if presentation == .capsule { return 52 }
        let count = max(1, matches.count)
        let rows = presentation == .stacked ? (count + 1) / 2 : count
        return min(224, CGFloat(rows) * 48 + 4)
    }
    private var floatingPanel: some View {
        ScrollView {
            suggestions
                .fixedSize(horizontal: false, vertical: true)
                .onGeometryChange(for: CGFloat.self) {
                    $0.size.height
                } action: { height in
                    if height.isFinite && height > 0 && abs(height - measuredHeight) > 0.5 {
                        measuredHeight = height
                    }
                }
        }
        .frame(height: floatingHeight)
        .frame(maxWidth: .infinity)
        .padding(5)
        .background(palette.surface, in: RoundedRectangle(cornerRadius: 14))
        .overlay { RoundedRectangle(cornerRadius: 14).strokeBorder(palette.edge).allowsHitTesting(false) }
        .shadow(color: .black.opacity(0.15), radius: 9, y: 4)
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("crafted-combo-floating-panel")
    }

    private var arrow: some View {
        Image(systemName: "chevron.down")
            .font(.subheadline.weight(.semibold))
            .rotationEffect(.degrees(open && dropdown != .menu ? 180 : 0))
            .frame(width: 44, height: 44)
            .contentShape(Rectangle())
            .foregroundStyle(palette.accent)
    }
    @ViewBuilder private var dropdownAction: some View {
        #if os(watchOS)
            arrowButton
        #else
            if dropdown == .menu {
                Menu {
                    if matches.isEmpty { Text(word("combo.empty")) }
                    ForEach(matches, id: \.self) { suggestion in
                        Button {
                            select(suggestion)
                        } label: {
                            if text == suggestion {
                                Label(suggestion, systemImage: "checkmark")
                            } else {
                                Text(verbatim: suggestion)
                            }
                        }
                    }
                } label: {
                    arrow
                }
                .buttonStyle(.plain)
                .accessibilityLabel(word("combo.show"))
                .accessibilityIdentifier("crafted-combo-menu")
            } else {
                arrowButton
            }
        #endif
    }
    private var arrowButton: some View {
        Button {
            if open {
                open = false
                focused = false
            } else {
                open = true
                control.focus()
            }
        } label: {
            arrow
        }
        .buttonStyle(.plain)
        .accessibilityLabel(word(open ? "combo.hide" : "combo.show"))
        .accessibilityIdentifier("crafted-combo-arrow")
    }

    @ViewBuilder private var suggestions: some View {
        if matches.isEmpty {
            Text(verbatim: word("combo.empty"))
                .font(config.theme.support).foregroundStyle(palette.secondary)
                .frame(maxWidth: .infinity, alignment: .leading).padding(12)
        } else if presentation == .capsule {
            ScrollView(.horizontal) {
                HStack(spacing: 6) {
                    ForEach(matches, id: \.self) { suggestion in
                        option(suggestion, capsule: true)
                    }
                }.padding(4)
            }.scrollIndicators(.hidden)
        } else if presentation == .stacked {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 112), spacing: 6)], spacing: 6) {
                ForEach(matches, id: \.self) { option($0) }
            }.padding(4)
        } else {
            VStack(spacing: presentation == .tile ? 6 : 0) {
                ForEach(matches, id: \.self) { suggestion in
                    option(suggestion)
                    if suggestion != matches.last && (presentation == .automatic || presentation == .split) {
                        Divider()
                    }
                }
            }
            .padding(presentation == .tile ? 4 : 0)
            .background(
                presentation == .minimal ? .clear : palette.surface, in: RoundedRectangle(cornerRadius: 12)
            )
            .overlay {
                if presentation == .automatic || presentation == .outline || presentation == .split {
                    RoundedRectangle(cornerRadius: 12).strokeBorder(
                        palette.edge, lineWidth: presentation == .outline ? 2 : 1
                    )
                    .allowsHitTesting(false)
                }
            }
        }
    }

    private func option(_ suggestion: String, capsule: Bool = false) -> some View {
        Button {
            select(suggestion)
        } label: {
            HStack(spacing: 8) {
                if presentation == .rail {
                    Capsule().fill(text == suggestion ? palette.accent : palette.edge).frame(
                        width: 3, height: 25)
                }
                if presentation == .split {
                    Image(systemName: "arrow.turn.down.right").foregroundStyle(palette.secondary)
                }
                Text(verbatim: suggestion).foregroundStyle(palette.ink)
                if !capsule { Spacer(minLength: 0) }
                if text == suggestion { Image(systemName: "checkmark").foregroundStyle(palette.accent) }
            }
            .frame(minHeight: 44)
            .padding(.horizontal, 12)
            .background {
                if capsule {
                    Capsule().fill(palette.accent.opacity(0.13))
                } else if presentation == .tile || presentation == .stacked {
                    RoundedRectangle(cornerRadius: 8).fill(palette.well)
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(text == suggestion ? .isSelected : [])
    }

    private func select(_ value: String) {
        guard eligible else { return }
        focused = false
        open = false
        text = value
        onSelect?(value)
    }
}

enum SuggestionPolicy {
    static func matches(
        _ query: String, options: [String], mode: CraftedSuggestionMatch, limit: Int, locale: Locale
    ) -> [String] {
        guard limit > 0 else { return [] }
        let normalized = query.trimmingCharacters(in: .whitespacesAndNewlines)
        let flags: String.CompareOptions = [.caseInsensitive, .diacriticInsensitive]
        var seen = Set<String>()
        var result: [String] = []
        for option in options where !option.isEmpty {
            let range = option.range(of: normalized, options: flags, locale: locale)
            guard
                normalized.isEmpty
                    || (mode == .contains ? range != nil : range?.lowerBound == option.startIndex),
                seen.insert(option).inserted
            else { continue }
            result.append(option)
            if result.count == limit { break }
        }
        return result
    }
}

/// A search input with explicit submit and cancellation-aware debounced query delivery.
/// Its default capsule is replaceable by any CraftedStyle.
public struct CraftedSearchBar: View {
    @Binding private var text: String
    @State private var expanded = false
    @State private var control = CraftedFieldControl()
    @FocusState private var focused: Bool
    @Environment(\.crafted) private var config
    @Environment(\.isEnabled) private var enabled
    @Environment(\.locale) private var locale
    @Environment(\.colorScheme) private var scheme
    private let prompt: String?
    private let onSearch: (@Sendable (String) async -> Void)?
    private let onSubmit: (@MainActor (String) -> Void)?
    private let onCancel: (@MainActor () -> Void)?

    public init(
        text: Binding<String>, prompt: String? = nil,
        onSearch: (@Sendable (String) async -> Void)? = nil,
        onCancel: (@MainActor () -> Void)? = nil,
        onSubmit: (@MainActor (String) -> Void)? = nil
    ) {
        _text = text
        self.prompt = prompt
        self.onSearch = onSearch
        self.onCancel = onCancel
        self.onSubmit = onSubmit
    }
    private var eligible: Bool { enabled && config.readOnly != true }
    private var presentation: CraftedSearchStyle { config.searchStyle ?? .automatic }
    private var palette: CraftedPalette { scheme == .dark ? config.theme.dark : config.theme.light }
    private func word(_ key: String) -> String { CraftedText.package(key).resolve(locale) }
    private var inlineSubmit: Bool {
        onSubmit != nil && ![.minimal, .split, .banner, .expandable, .cancel].contains(presentation)
    }

    public var body: some View {
        Group {
            switch presentation {
            case .expandable where !expanded && text.isEmpty:
                Button {
                    guard eligible else { return }
                    expanded = true
                } label: {
                    Label(word("search.open"), systemImage: "magnifyingglass")
                        .frame(minHeight: 44).padding(.horizontal, 12)
                        .background(palette.well, in: Capsule())
                }.buttonStyle(.plain).disabled(!eligible)
            case .split:
                HStack(spacing: 6) {
                    field
                    if onSubmit != nil { submitButton(textLabel: true) }
                }
            case .banner:
                VStack(alignment: .leading, spacing: 5) {
                    field
                    if onSubmit != nil { submitButton(textLabel: true, fullWidth: true) }
                }
            case .expandable, .cancel:
                VStack(alignment: .leading, spacing: 5) {
                    field
                    HStack {
                        if onSubmit != nil { submitButton(textLabel: true) }
                        Spacer(minLength: 4)
                        Button(word("search.cancel"), action: cancel)
                            .font(config.theme.support)
                            .frame(minHeight: 44).disabled(!eligible)
                    }
                }
                .task(id: expanded) { if expanded { control.focus() } }
            default:
                field
            }
        }
        .onChange(of: eligible) { _, value in
            if !value {
                expanded = false
                focused = false
            }
        }
    }

    private var field: some View {
        CraftedTextField.search(text: $text, onSearch: onSearch)
            .craftedControl(control)
            .craftedFocused($focused)
            .transformEnvironment(\.crafted) { value in
                if value.style == nil && value.custom == nil { value.style = .searchBar }
                if let prompt { value.prompt = .some(.verbatim(prompt)) }
                if inlineSubmit {
                    value.terminal = Slot { AnyView(submitButton(textLabel: presentation == .inline)) }
                }
            }
            .onSubmit { submit() }
    }

    private func submitButton(textLabel: Bool, fullWidth: Bool = false) -> some View {
        Button(action: submit) {
            Group {
                if textLabel {
                    Text(word("search.action")).font(config.theme.support.weight(.semibold))
                } else {
                    Image(
                        systemName: presentation == .automatic ? "arrow.right.circle.fill" : "magnifyingglass"
                    )
                    .font(.title3)
                }
            }
            .padding(.horizontal, textLabel ? 10 : 0)
            .frame(minWidth: 44, minHeight: 44)
            .frame(maxWidth: fullWidth ? .infinity : nil)
            .background {
                if presentation == .tile {
                    RoundedRectangle(cornerRadius: 8).fill(palette.well)
                } else if presentation == .capsule || presentation == .split || presentation == .banner
                    || presentation == .expandable
                {
                    Capsule().fill(palette.accent.opacity(0.14))
                }
            }
            .overlay {
                if presentation == .orbit { Circle().strokeBorder(palette.accent, lineWidth: 1.5) }
                if presentation == .outline { RoundedRectangle(cornerRadius: 8).strokeBorder(palette.edge) }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .foregroundStyle(palette.accent)
        .accessibilityLabel(word("search.submit"))
        .disabled(!eligible)
    }

    private func submit() {
        guard eligible else { return }
        onSubmit?(text)
    }
    private func cancel() {
        guard eligible else { return }
        focused = false
        expanded = false
        text = ""
        onCancel?()
    }
}

/// The nearest sibling container can elevate itself while a descendant combo dropdown is open.
/// Ordinary sibling fields already float without reserving layout space.
public struct CraftedFloatingDropdownPreference: PreferenceKey {
    public static let defaultValue = false
    public static func reduce(value: inout Bool, nextValue: () -> Bool) { value = value || nextValue() }
}

private struct FloatingDropdownLayer: ViewModifier {
    @State private var active = false
    func body(content: Content) -> some View {
        content
            .onPreferenceChange(CraftedFloatingDropdownPreference.self) { active = $0 }
            .zIndex(active ? 1 : 0)
    }
}
extension View {
    /// Use on a card or nested group that contains combo boxes and overlaps adjacent sibling groups.
    public func craftedFloatingDropdownLayer() -> some View { modifier(FloatingDropdownLayer()) }
}
