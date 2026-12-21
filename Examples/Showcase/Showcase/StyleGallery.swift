import CraftedTextField
import SwiftUI

/// Every category uses the same exhaustive shell catalog. Component-specific designs are separate
/// from shell styles, so users can compare them without a combinatorial explosion of preview cards.
enum InputCategory: String, CaseIterable, Identifiable {
    case text, secure, multiline, otp, pin, token, rich, combo, search, phone
    var id: Self { self }
    var title: String {
        switch self {
        case .text: "Text Field"
        case .phone: "Phone Number"
        case .secure: "Secure Field"
        case .multiline: "Multiline"
        case .otp: "OTP"
        case .pin: "PIN"
        case .token: "Token / Tag / Chip"
        case .rich: "Rich Text"
        case .combo: "Combo Box / Autocomplete"
        case .search: "Search Bar"
        }
    }
    var symbol: String {
        switch self {
        case .text: "character.cursor.ibeam"
        case .phone: "phone"
        case .secure: "lock"
        case .multiline: "text.alignleft"
        case .otp: "123.rectangle"
        case .pin: "number.square"
        case .token: "tag"
        case .rich: "textformat"
        case .combo: "list.bullet.rectangle"
        case .search: "magnifyingglass"
        }
    }
    var studioPresets: [ExamplePreset] {
        switch self {
        case .text: [.email, .name, .username, .url, .amount, .reference]
        case .phone: [.phone]
        case .secure: [.password, .newPassword]
        case .multiline: [.multiline]
        case .otp: [.otp]
        case .pin: [.pin]
        case .search: [.search]
        case .token, .rich, .combo: []
        }
    }
    var isCode: Bool { self == .otp || self == .pin }
    var variants: [ComponentVariant] {
        switch self {
        case .otp, .pin: CraftedCodeCellStyle.allCases.map(ComponentVariant.segment)
        case .secure: CraftedSecureStyle.allCases.map(ComponentVariant.secure)
        case .search: CraftedSearchStyle.allCases.map(ComponentVariant.search)
        case .token: CraftedChipStyle.allCases.map(ComponentVariant.chip)
        case .combo: CraftedComboStyle.allCases.map(ComponentVariant.combo)
        case .rich: CraftedRichTextStyle.allCases.map(ComponentVariant.rich)
        case .text, .multiline, .phone: []
        }
    }
    var variantHeading: String {
        switch self {
        case .otp, .pin: "Segment styles"
        case .secure: "Secure field styles"
        case .search: "Search layouts"
        case .token: "Chip styles"
        case .combo: "Suggestion styles"
        case .rich: "Formatting toolbar styles"
        default: "Component styles"
        }
    }
    var defaultVariant: ComponentVariant? { variants.first }
    var detail: String {
        let shells = "\(CraftedStyle.allCases.count) shell styles"
        return variants.isEmpty ? shells : shells + " · \(variants.count) " + variantHeading.lowercased()
    }
}

/// A single typed catalog shared by gallery search, presets, source labels and the hosting test.
enum ComponentVariant: Hashable, Identifiable {
    case segment(CraftedCodeCellStyle)
    case secure(CraftedSecureStyle)
    case search(CraftedSearchStyle)
    case chip(CraftedChipStyle)
    case combo(CraftedComboStyle)
    case rich(CraftedRichTextStyle)
    var raw: String {
        switch self {
        case .segment(let v): v.rawValue
        case .secure(let v): v.rawValue
        case .search(let v): v.rawValue
        case .chip(let v): v.rawValue
        case .combo(let v): v.rawValue
        case .rich(let v): v.rawValue
        }
    }
    var id: String {
        let prefix: String
        switch self {
        case .segment: prefix = "segment"
        case .secure: prefix = "secure"
        case .search: prefix = "search"
        case .chip: prefix = "chip"
        case .combo: prefix = "combo"
        case .rich: prefix = "rich"
        }
        return prefix + "-" + raw
    }
    var name: String {
        raw.reduce(into: "") { text, char in
            if char.isUppercase { text += " " }
            text.append(char)
        }.capitalized
    }
    var shell: CraftedStyle {
        // The directly listed component variant uses its namesake shell when one exists.
        switch raw {
        case "automatic": return .adaptive
        case "expandable", "cancel": return .searchBar
        case "concealed", "shield": return .square
        case "meter", "checklist": return .rail
        case "grouped": return .ticket
        case "connected": return .frame
        case "rounded", "outlined", "minimal", "native":
            // Keep the original component's compatible outline shell for these legacy design IDs.
            return .outline
        default: return CraftedStyle(rawValue: raw) ?? .outline
        }
    }
    var source: String {
        switch self {
        case .segment: ".craftedCodeCellStyle(." + raw + ")"
        case .secure: ".craftedSecureStyle(." + raw + ")"
        case .search: ".craftedSearchStyle(." + raw + ")"
        case .chip: "chipStyle: ." + raw
        case .combo: ".craftedComboStyle(." + raw + ")"
        case .rich: ".craftedRichTextStyle(." + raw + ")"
        }
    }
    var cell: CraftedCodeCellStyle {
        if case .segment(let value) = self { return value }
        return .automatic
    }
    var chip: CraftedChipStyle {
        if case .chip(let value) = self { return value }
        return .capsule
    }
    var secure: CraftedSecureStyle {
        if case .secure(let value) = self { return value }
        return .automatic
    }
    var search: CraftedSearchStyle {
        if case .search(let value) = self { return value }
        return .automatic
    }
    var combo: CraftedComboStyle {
        if case .combo(let value) = self { return value }
        return .automatic
    }
    var rich: CraftedRichTextStyle {
        if case .rich(let value) = self { return value }
        return .automatic
    }
}

typealias GallerySelection = (CraftedStyle, ExamplePreset, ComponentVariant?, Int) -> Void

struct Gallery: View {
    let choose: GallerySelection
    @State private var query = ""

    var body: some View {
        Group {
            if query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                List {
                    Section("Input categories") {
                        ForEach(InputCategory.allCases) { category in
                            NavigationLink {
                                CategoryGallery(category: category, choose: choose)
                            } label: {
                                HStack(spacing: 14) {
                                    Image(systemName: category.symbol)
                                        .font(.title3)
                                        .foregroundStyle(.tint)
                                        .frame(width: 40, height: 40)
                                        .background(.tint.opacity(0.1), in: RoundedRectangle(cornerRadius: 12))
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(category.title).font(.headline)
                                        Text(category.detail).font(.caption).foregroundStyle(.secondary)
                                    }
                                }
                                .padding(.vertical, 6)
                            }
                            .accessibilityIdentifier("category-" + category.rawValue)
                        }
                    }
                }
            } else {
                // A search from the index previews matching text styles immediately. Each category
                // also has its own search, including its independent chip or segment variations.
                StyleCatalog(category: .text, preset: .email, query: query, choose: choose)
            }
        }
        .navigationTitle("Styles")
        #if os(iOS)
            .searchable(
                text: $query, placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Find a text field style")
        #else
            .searchable(text: $query, prompt: "Find a text field style")
        #endif
    }
}

private struct CategoryGallery: View {
    let category: InputCategory
    let choose: GallerySelection
    @State private var query = ""
    @State private var preset: ExamplePreset
    @State private var variant: ComponentVariant?
    @State private var length: Int
    @State private var clearStyle = CraftedClearStyle.automatic
    @State private var completion = CraftedCompletionAnimation.automatic
    @State private var dropdown = CraftedComboDropdown.automatic
    @State private var maskSize = CraftedPINMaskSize.medium
    @State private var maskSymbol = CraftedPINMaskSymbol.dot

    init(category: InputCategory, choose: @escaping GallerySelection) {
        self.category = category
        self.choose = choose
        _preset = State(initialValue: category.studioPresets.first ?? .email)
        _length = State(initialValue: category == .pin ? 4 : 6)
        _variant = State(initialValue: category.defaultVariant)
    }

    var body: some View {
        StyleCatalog(
            category: category, preset: preset, query: query, variant: variant,
            length: length, clearStyle: clearStyle, completion: completion, dropdown: dropdown,
            maskSize: maskSize, maskSymbol: maskSymbol, choose: choose
        ) {
            VStack(alignment: .leading, spacing: 10) {
                if category.studioPresets.count > 1 {
                    Picker("Input type", selection: $preset) {
                        ForEach(category.studioPresets, id: \.self) { Text($0.rawValue).tag($0) }
                    }
                }
                if !category.variants.isEmpty {
                    Picker("Component style for shell previews", selection: $variant) {
                        ForEach(category.variants) { item in Text(item.name).tag(Optional(item)) }
                    }
                }
                if category.isCode {
                    Stepper("Digits: \(length)", value: $length, in: 4...8)
                }
                if category == .pin {
                    Picker("PIN mask size", selection: $maskSize) {
                        ForEach(CraftedPINMaskSize.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                    }
                    Picker("PIN mask symbol", selection: $maskSymbol) {
                        ForEach(CraftedPINMaskSymbol.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                    }
                }
                if category.isCode || category == .secure {
                    Picker("Completion animation", selection: $completion) {
                        ForEach(CraftedCompletionAnimation.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                    }
                }
                if category == .combo {
                    Picker("Dropdown", selection: $dropdown) {
                        ForEach(CraftedComboDropdown.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                    }
                }
                Picker("Clear button", selection: $clearStyle) {
                    ForEach(CraftedClearStyle.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                }
            }
            .pickerStyle(.menu)
        }
        .navigationTitle(category.title)
        #if os(iOS)
            .searchable(
                text: $query, placement: .navigationBarDrawer(displayMode: .always), prompt: "Find a style")
        #else
            .searchable(text: $query, prompt: "Find a style")
        #endif
    }
}

private struct StyleCatalog<Header: View>: View {
    let category: InputCategory
    let preset: ExamplePreset
    let query: String
    var variant: ComponentVariant? = nil
    var length = 6
    var clearStyle = CraftedClearStyle.automatic
    var completion = CraftedCompletionAnimation.automatic
    var dropdown = CraftedComboDropdown.automatic
    var maskSize = CraftedPINMaskSize.medium
    var maskSymbol = CraftedPINMaskSymbol.dot
    let choose: GallerySelection
    @ViewBuilder var header: () -> Header

    private var componentMatches: [ComponentVariant] {
        category.variants.filter { matches($0.raw) || matches($0.name) || matches(category.variantHeading) }
    }
    private var families: [StyleFamily] { StyleFamily.allCases.filter { !$0.matches(query).isEmpty } }
    private var columns: [GridItem] { [GridItem(.adaptive(minimum: 300), spacing: 16, alignment: .top)] }
    private func matches(_ value: String) -> Bool {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return term.isEmpty || value.localizedCaseInsensitiveContains(term)
    }

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 22) {
                header()
                if !componentMatches.isEmpty {
                    sectionHeader(category.variantHeading, count: componentMatches.count)
                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(componentMatches) { item in
                            PreviewCard(
                                category: category, preset: preset, style: item.shell,
                                variant: item, length: length, example: .component, clearStyle: clearStyle,
                                completion: completion, dropdown: dropdown, maskSize: maskSize,
                                maskSymbol: maskSymbol, choose: choose)
                        }
                    }
                    .craftedFloatingDropdownLayer()
                }
                ForEach(families) { family in
                    let variants = family.matches(query)
                    sectionHeader(family.rawValue, count: variants.count)
                        .accessibilityIdentifier("family-\(family.rawValue)")
                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(variants, id: \.self) { style in
                            PreviewCard(
                                category: category, preset: preset, style: style, variant: variant,
                                length: length, example: .shell, clearStyle: clearStyle, completion: completion,
                                dropdown: dropdown, maskSize: maskSize, maskSymbol: maskSymbol, choose: choose)
                        }
                    }
                    .craftedFloatingDropdownLayer()
                }
                if families.isEmpty && componentMatches.isEmpty {
                    ContentUnavailableView.search(text: query)
                }
            }
            .padding()
        }
        #if os(iOS)
            .scrollDismissesKeyboard(.interactively)
        #endif
    }

    private func sectionHeader(_ title: String, count: Int) -> some View {
        HStack {
            Text(title).font(.title3.weight(.semibold))
            Spacer()
            Text("\(count)").font(.subheadline.monospacedDigit()).foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isHeader)
    }
}

extension StyleCatalog where Header == EmptyView {
    fileprivate init(
        category: InputCategory, preset: ExamplePreset, query: String, choose: @escaping GallerySelection
    ) {
        self.init(category: category, preset: preset, query: query, choose: choose) { EmptyView() }
    }
}

enum PreviewKind { case shell, component }

/// Each card owns a private draft. Editing one style never fills or reveals another card.
struct PreviewCard: View {
    let category: InputCategory
    let preset: ExamplePreset
    let style: CraftedStyle
    let variant: ComponentVariant?
    let length: Int
    let example: PreviewKind
    var clearStyle = CraftedClearStyle.automatic
    var completion = CraftedCompletionAnimation.automatic
    var dropdown = CraftedComboDropdown.automatic
    var maskSize = CraftedPINMaskSize.medium
    var maskSymbol = CraftedPINMaskSymbol.dot
    let choose: GallerySelection
    @State private var draft = ""
    @State private var tags = ["Swift", "SwiftUI"]
    @State private var document = NSAttributedString(string: "")
    @State private var submitted: String?
    @State private var resetRevision = 0

    private var name: String { example == .component ? variant?.name ?? style.displayName : style.displayName }
    private var code: String {
        let shell = ".craftedStyle(." + style.rawValue + ")"
        if example == .component, let variant { return shell + "\n" + variant.source }
        return shell
    }
    private var identifier: String { example == .component ? variant?.id ?? style.rawValue : style.rawValue }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(name).font(.headline)
                    .accessibilityIdentifier("preview-" + category.rawValue + "-" + identifier)
                Spacer()
                if !category.studioPresets.isEmpty {
                    Button("Use") { choose(style, preset, variant, length) }
                        .accessibilityLabel("Use " + name)
                        .accessibilityIdentifier("use-" + identifier)
                }
                Button("Reset", systemImage: "arrow.counterclockwise", action: reset)
                    .labelStyle(.iconOnly)
                    .buttonStyle(.plain)
                    .accessibilityLabel("Reset " + name)
                    .accessibilityIdentifier("reset-" + category.rawValue + "-" + identifier)
            }
            Text(verbatim: code)
                .font(.caption.monospaced())
                .foregroundStyle(.secondary)
            input
                .craftedStyle(style)
                .craftedValidation(.onChange)
                .craftedClear(.always)
                .craftedClearStyle(clearStyle)
                .craftedCompletionAnimation(completion)
                .craftedComboDropdown(dropdown)
                .craftedPINMask(size: maskSize, symbol: maskSymbol)
                .id(resetRevision)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background, in: RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .strokeBorder(.secondary.opacity(0.15))
                .allowsHitTesting(false)
        }
        .craftedFloatingDropdownLayer()
        .onChange(of: preset) { _, _ in reset() }
        .onChange(of: length) { _, _ in if category.isCode { reset() } }
        .onDisappear { if category.isCode || category == .secure { draft = "" } }
    }

    @ViewBuilder private var input: some View {
        switch category {
        case .text, .multiline, .phone:
            preset.editor($draft)
        case .secure:
            preset.editor($draft).craftedSecureStyle(variant?.secure ?? .automatic)
        case .otp:
            CraftedTextField.otp(text: $draft, length: length)
                .craftedCodeCellStyle(variant?.cell ?? .automatic).craftedCodeWave()
        case .pin:
            CraftedTextField.pin(text: $draft, length: length)
                .craftedCodeCellStyle(variant?.cell ?? .automatic).craftedCodeWave()
        case .token:
            CraftedTokenInput("Skills", tokens: $tags, maximum: 8, chipStyle: variant?.chip ?? .capsule)
        case .rich:
            CraftedRichTextEditor("Notes", text: $document, prompt: "Select text to format it", height: 106)
                .craftedRichTextStyle(variant?.rich ?? .automatic)
        case .combo:
            CraftedComboBox(
                "City", text: $draft, options: ["Dhaka", "Chattogram", "Sylhet", "Rajshahi", "Tokyo", "Berlin"]
            )
            .craftedComboStyle(variant?.combo ?? .automatic)
        case .search:
            VStack(alignment: .leading, spacing: 6) {
                CraftedSearchBar(
                    text: $draft, prompt: "Search cities", onCancel: { submitted = nil },
                    onSubmit: { submitted = $0 }
                )
                .craftedSearchStyle(variant?.search ?? .automatic)
                if let submitted {
                    let results = ["Dhaka", "Chattogram", "Sylhet", "Rajshahi", "Tokyo", "Berlin"]
                        .filter { submitted.isEmpty || $0.localizedCaseInsensitiveContains(submitted) }
                    Text(verbatim: results.isEmpty ? "No matches" : results.joined(separator: ", "))
                        .font(.caption).foregroundStyle(.secondary)
                }
            }
        }
    }

    private func reset() {
        draft = ""
        tags = ["Swift", "SwiftUI"]
        document = NSAttributedString(string: "")
        submitted = nil
        resetRevision &+= 1
    }
}
