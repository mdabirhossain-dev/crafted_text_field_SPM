import CraftedTextField
import SwiftUI

struct MotionGallery: View {
    private enum Page: String, CaseIterable {
        case fields = "Fields"
        case search = "Search"
        case more = "More"
    }
    @State private var page = Page.fields
    @State private var motion = CraftedMotion.smooth
    @Environment(\.accessibilityReduceMotion) private var reduced
    @Environment(\.colorScheme) private var scheme

    private var transition: Animation? {
        if reduced || motion == .none { return nil }
        return motion == .spring ? .spring(response: 0.32, dampingFraction: 0.84) : .easeInOut(duration: 0.24)
    }

    var body: some View {
        VStack(spacing: 0) {
            Picker("Examples", selection: $page) {
                ForEach(Page.allCases, id: \.self) { Text($0.rawValue).tag($0) }
            }
            .pickerStyle(.segmented).padding().frame(maxWidth: 620)
            if reduced { Text("Reduce Motion is on").font(.footnote).foregroundStyle(.secondary) }
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    switch page {
                    case .fields: MotionFields()
                    case .search: SearchDemo(animation: transition)
                    case .more: InputDemos(animation: transition)
                    }
                }
                .padding().frame(maxWidth: 620)
            }
            #if !os(visionOS)
                .scrollDismissesKeyboard(.interactively)
            #endif
            .craftedMotion(motion)
        }
        .background(CraftedPalette(dark: scheme == .dark).canvas)
        .navigationTitle("Motion")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Menu {
                    Picker("Motion", selection: $motion) {
                        ForEach(CraftedMotion.allCases, id: \.self) { Text($0.rawValue.capitalized).tag($0) }
                    }
                } label: {
                    Label(motion.rawValue.capitalized, systemImage: "slider.horizontal.3")
                }
            }
        }
    }
}

private struct MotionFields: View {
    @State private var drafts: [CraftedStyle: String] = [:]
    @FocusState private var focused: CraftedStyle?
    private var compact: CraftedConfiguration {
        var config = CraftedConfiguration()
        config.reserveMessage = false
        return config
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Floating labels").font(.title3.bold())
            Text(
                "Type and clear the last character. The last two also lift on focus; the last settles on the border."
            )
            .font(.callout).foregroundStyle(.secondary)
            example(.slideUp, "Full name")
            example(.shrinkUp, "Company")
            example(.floating, "Job title")
            example(.floatingEdge, "Floating to border")
            Divider()
            Text("Underlines").font(.title3.bold())
            example(.centerUnderline, "From the center")
            example(.splitUnderline, "From both ends")
            example(.underline, "From the leading edge")
            Divider()
            Text("Borders and fill").font(.title3.bold())
            example(.trace, "One continuous stroke")
            example(.splitTrace, "Two strokes meet")
            example(.gradientTrace, "Gradient circuit", title: .shrinkUp)
            example(.cornerTrace, "Four corners")
            example(.focusSweep, "Tint sweep", title: .slideUp)
            Button("Dismiss keyboard") { focused = nil }.buttonStyle(.bordered)
        }
        .craftedConfiguration(compact)
    }

    private func example(_ style: CraftedStyle, _ titleText: String, title: CraftedTitle = .automatic)
        -> some View
    {
        VStack(alignment: .leading, spacing: 6) {
            Text(style.displayName + " · ." + style.rawValue).font(.caption.monospaced().weight(.medium))
                .foregroundStyle(.secondary)
                .accessibilityIdentifier("motion-\(style.rawValue)")
            CraftedTextField(
                titleText, text: Binding(get: { drafts[style] ?? "" }, set: { drafts[style] = $0 })
            )
            .craftedStyle(style).craftedTitle(title)
            .craftedFocused($focused, equals: style)
        }
    }
}

/// Keep a single mounted editor. Only the visible width and the launch button change.
private struct SearchDemo: View {
    let animation: Animation?
    @State private var query = ""
    @State private var expanded = false
    @State private var searchControl = CraftedFieldControl()
    @State private var available: CGFloat = 300
    private let cities = ["Dhaka", "Dhanmondi", "Dubai", "Delhi", "Dublin", "Kyoto", "London", "Paris"]

    private var matches: [String] {
        Array(cities.filter { query.isEmpty || $0.localizedCaseInsensitiveContains(query) }.prefix(5))
    }

    var body: some View {
        Text("Expanding search").font(.title3.bold())
        Text("Tap the lens and type “Dh”. Pick a place to fill the field or tap Cancel to close.")
            .font(.callout).foregroundStyle(.secondary)
        VStack(alignment: .leading, spacing: 12) {
            ZStack(alignment: .topLeading) {
                CraftedTextField.search(text: $query)
                    .craftedStyle(.searchGlow).craftedTitle(.hidden).craftedPrompt("Search places")
                    .craftedControl(searchControl)
                    .craftedUndo(false).craftedClear(.always)
                    .mask(alignment: .leading) {
                        Rectangle().padding(-12).frame(width: expanded ? available : 56)
                    }
                    .opacity(expanded ? 1 : 0)
                    .disabled(!expanded).accessibilityHidden(!expanded)
                    .task(id: expanded) {
                        guard expanded else { return }
                        // Allow the mounted editor to become enabled and finish its layout update.
                        do { try await Task.sleep(for: .milliseconds(150)) } catch { return }
                        if !Task.isCancelled { searchControl.focus() }
                    }
                Button {
                    expanded = true
                } label: {
                    Image(systemName: "magnifyingglass").font(.title3.bold()).foregroundStyle(.white)
                        .frame(width: 56, height: 56)
                        .background(
                            LinearGradient(
                                colors: [.indigo, .blue], startPoint: .leading, endPoint: .trailing),
                            in: Circle())
                }
                .buttonStyle(.plain).accessibilityLabel("Open search")
                .opacity(expanded ? 0 : 1).disabled(expanded).allowsHitTesting(!expanded).accessibilityHidden(
                    expanded)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .onGeometryChange(for: CGFloat.self) {
                $0.size.width
            } action: {
                available = max(1, $0)
            }
            .animation(animation, value: expanded)
            if expanded {
                HStack {
                    Text(query.isEmpty ? "Places" : "Matches").font(.headline)
                    Spacer()
                    Button("Cancel") {
                        query = ""
                        expanded = false
                    }
                }
                if matches.isEmpty { Text("No matching places").foregroundStyle(.secondary) }
                VStack(spacing: 2) {
                    ForEach(matches, id: \.self) { city in
                        Button {
                            query = city
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: "mappin.and.ellipse").foregroundStyle(.tint)
                                Text(highlight(city))
                                Spacer()
                                Image(systemName: "arrow.up.left").foregroundStyle(.secondary)
                            }
                            .padding(.horizontal, 14).frame(minHeight: 48)
                            .background(.background, in: RoundedRectangle(cornerRadius: 10))
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain).accessibilityLabel(city)
                        .transition(animation == nil ? .identity : .opacity.combined(with: .offset(y: -6)))
                    }
                }
                .animation(animation, value: matches)
            }
        }
    }

    private func highlight(_ string: String) -> AttributedString {
        var result = AttributedString(string)
        if !query.isEmpty, let range = result.range(of: query, options: .caseInsensitive) {
            result[range].font = .body.bold()
        }
        return result
    }
}

private struct InputDemos: View {
    let animation: Animation?
    @State private var code = ""
    @State private var password = ""
    @State private var note = ""
    @State private var tag = ""
    @State private var tags = ["SwiftUI", "Design"]
    @State private var validationExample = ""
    @State private var shakeControl = CraftedFieldControl()

    private var criteria: Int {
        [
            password.count >= 8, password.contains(where: \.isUppercase), password.contains(where: \.isNumber),
            password.contains { $0.isPunctuation || $0.isSymbol },
        ].filter { $0 }.count
    }

    var body: some View {
        Text("Validation shake").font(.title3.bold())
        CraftedTextField.email(text: $validationExample)
            .craftedRequired().craftedStyle(.splitTrace).craftedValidation(.manual)
            .craftedControl(shakeControl)
        Button("Validate email") { Task { await shakeControl.validate() } }
            .buttonStyle(.bordered)
        Divider()
        Text("Code wave").font(.title3.bold())
        CraftedTextField.otp(text: $code).craftedCodeWave().craftedValidation(.onChange)
            .craftedStyle(.splitTrace).craftedHelper("Try six sample digits. Only the local format is checked.")
        Divider()
        Text("Password requirements").font(.title3.bold())
        VStack(alignment: .leading, spacing: 8) {
            CraftedTextField.newPassword(text: $password, rules: [.password(symbol: true)])
                .craftedStyle(.trace).craftedClear(.never)
                .craftedHelper("Use sample text with 8 characters, a capital letter, a number and a symbol.")
            let count = criteria
            HStack(spacing: 5) {
                ForEach(0..<4, id: \.self) { index in
                    Capsule().fill(
                        index < count ? (count == 4 ? Color.green : .indigo) : Color.secondary.opacity(0.22)
                    )
                    .frame(height: 5)
                }
            }
            .accessibilityHidden(true)
            .animation(animation, value: count)
            Text("\(count) of 4 requirements met").font(.footnote.monospacedDigit())
        }
        Divider()
        Text("Removable tags").font(.title3.bold())
        CraftedTextField("Topic", text: $tag)
            .craftedStyle(.centerUnderline)
            .craftedTrailing {
                Button("Add") {
                    let next = tag.trimmingCharacters(in: .whitespacesAndNewlines)
                    guard !next.isEmpty, !tags.contains(next) else { return }
                    tags.append(next)
                    tag = ""
                }.frame(minHeight: 44)
            }
            .craftedUndo(false)
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 118))], alignment: .leading) {
            ForEach(tags, id: \.self) { item in
                Button {
                    tags.removeAll { $0 == item }
                } label: {
                    HStack {
                        Text(verbatim: item).lineLimit(1)
                        Image(systemName: "xmark").font(.caption.bold())
                    }
                    .padding(.horizontal, 12).frame(minHeight: 44)
                    .background(.tint.opacity(0.12), in: Capsule())
                }
                .buttonStyle(.plain).accessibilityLabel("Remove \(item)")
                .transition(animation == nil ? .identity : .scale.combined(with: .opacity))
            }
        }.animation(animation, value: tags)
        Divider()
        Text("Growing notes").font(.title3.bold())
        CraftedTextField.multiline(text: $note, lines: 1...5)
            .craftedStyle(.gradientTrace).craftedPrompt("Add a note").craftedLimit(.soft(240))
    }
}
