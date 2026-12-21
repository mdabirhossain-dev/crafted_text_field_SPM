import CraftedTextField
import SwiftUI

#if os(macOS)
    import AppKit
#elseif canImport(UIKit)
    import UIKit
#endif

@main struct ShowcaseApp: App {
    var body: some Scene { WindowGroup { Showcase() } }
}

struct Showcase: View {
    @State private var settings = Studio()
    @State private var selection = 0
    var body: some View {
        TabView(selection: $selection) {
            NavigationStack { StudioView(settings: $settings) }
                .tabItem { Label("Studio", systemImage: "slider.horizontal.3") }.tag(0)
            NavigationStack {
                Gallery { style, preset, variant, length in
                    settings.preset = preset
                    settings.style = style
                    settings.codeCell = variant?.cell ?? .automatic
                    settings.secureStyle = variant?.secure ?? .automatic
                    settings.searchStyle = variant?.search ?? .automatic
                    settings.codeLength = length
                    selection = 0
                }
            }.tabItem { Label("Styles", systemImage: "square.grid.2x2") }.tag(1)
            NavigationStack { MotionGallery() }
                .tabItem { Label("Motion", systemImage: "waveform.path") }.tag(4)
            NavigationStack { RecipeList() }.tabItem { Label("Recipes", systemImage: "book") }.tag(2)
            NavigationStack { FormLab() }.tabItem { Label("Form", systemImage: "list.bullet.rectangle") }.tag(3)
        }
        #if os(macOS)
            .frame(minWidth: 550, minHeight: 600)
        #endif
    }
}

private struct StudioView: View {
    @Binding var settings: Studio
    @Environment(\.colorScheme) private var scheme
    @State private var drafts: [ExamplePreset: String] = [:]
    @State private var full = true
    @State private var copied = false
    @State private var control = CraftedFieldControl()
    private var draft: Binding<String> {
        let preset = settings.preset
        return Binding(get: { drafts[preset] ?? "" }, set: { drafts[preset] = $0 })
    }
    private var source: String { settings.source(full: full) }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 12) {
                    Text(settings.style.rawValue.uppercased()).font(.caption.monospaced().bold())
                        .foregroundStyle(.secondary)
                    settings.preview(text: draft)
                        .craftedControl(control)
                    HStack {
                        Button("Validate") { Task { await control.validate() } }
                            .buttonStyle(.borderedProminent)
                        Button("Reset") {
                            control.resetValidation()
                            drafts[settings.preset] = ""
                        }
                        #if os(iOS)
                            Spacer()
                            Button("Hide keyboard", systemImage: "keyboard.chevron.compact.down") {
                                UIApplication.shared.sendAction(
                                    #selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                            }
                            .labelStyle(.iconOnly)
                            .accessibilityIdentifier("studio-hide-keyboard")
                        #endif
                    }
                }
                .padding(16).background(
                    CraftedPalette(dark: (settings.scheme ?? scheme) == .dark).canvas,
                    in: RoundedRectangle(cornerRadius: 18)
                )
                .environment(\.colorScheme, settings.scheme ?? scheme)
                GroupBox("Field") {
                    VStack(alignment: .leading, spacing: 12) {
                        choice(
                            "Preset",
                            Binding(
                                get: { settings.preset },
                                set: {
                                    if settings.preset != $0 { settings.codeLength = nil }
                                    settings.preset = $0
                                }))
                        Picker(
                            "Family",
                            selection: Binding(
                                get: { StyleFamily.containing(settings.style) },
                                set: { settings.style = $0.first }
                            )
                        ) {
                            ForEach(StyleFamily.allCases) { Text($0.rawValue).tag($0) }
                        }.pickerStyle(.menu)
                        let family = StyleFamily.containing(settings.style)
                        if family.variants.count > 1 {
                            Picker("Variation", selection: $settings.style) {
                                ForEach(family.variants, id: \.self) { Text($0.displayName).tag($0) }
                            }.pickerStyle(.menu)
                        }
                        Picker("Title", selection: $settings.title) {
                            ForEach(
                                CraftedTitle.allCases.filter {
                                    !settings.isCode || $0 == .automatic || $0 == .hidden || $0 == .above
                                }, id: \.self
                            ) { option in
                                Text(option.rawValue).tag(option)
                            }
                        }.pickerStyle(.menu)
                        metric(
                            "Custom radius", value: $settings.radius, defaultValue: 14, range: 0...60, step: 1)
                        metric(
                            "Custom stroke", value: $settings.stroke, defaultValue: 1, range: 0.5...5,
                            step: 0.25)
                        choice("Size", $settings.size)
                        choice("Appearance", $settings.appearance)
                        choice("Accent", $settings.accent)
                        choice("Language", $settings.language)
                        Toggle("Right to left", isOn: $settings.rtl)
                        choice("Message", $settings.message)
                        TextField("Helper", text: $settings.helper)
                        HStack {
                            TextField("Prefix", text: $settings.prefix)
                            TextField("Suffix", text: $settings.suffix)
                        }
                    }.padding(.top, 8)
                }
                GroupBox("Interaction") {
                    VStack(alignment: .leading, spacing: 12) {
                        choice("Validate", $settings.validation)
                        choice("Motion", $settings.motion)
                        choice("Feedback", $settings.haptics)
                        choice("Clear", $settings.clear)
                        choice("Clear button style", $settings.clearStyle)
                        if settings.isCode || settings.isSecure {
                            Toggle("Completion animation", isOn: $settings.completionEnabled)
                            if settings.completionEnabled {
                                choice("Completion style", $settings.completion)
                                Stepper(
                                    "Duration: \(settings.completionDuration.formatted(.number.precision(.fractionLength(2)))) s",
                                    value: $settings.completionDuration, in: 0.1...0.8, step: 0.05)
                                Stepper(
                                    "Stagger: \(settings.completionStagger.formatted(.number.precision(.fractionLength(3)))) s",
                                    value: $settings.completionStagger, in: 0...0.12, step: 0.005)
                            }
                        }
                        Toggle("Required", isOn: $settings.required)
                        if settings.required { choice("Required marker color", $settings.markerTint) }
                        Toggle("Undo clear", isOn: $settings.undo)
                        if settings.preset == .password || settings.preset == .newPassword {
                            choice("Secure field", $settings.secureStyle)
                        }
                        if settings.preset == .search {
                            choice("Search controls", $settings.searchStyle)
                        }
                        if settings.preset == .otp || settings.preset == .pin {
                            choice("Segments", $settings.codeCell)
                            if settings.preset == .pin {
                                choice("PIN mask size", $settings.maskSize)
                                choice("PIN mask symbol", $settings.maskSymbol)
                            }
                            Stepper(
                                "Digits: \(settings.resolvedCodeLength)",
                                value: Binding(
                                    get: { settings.resolvedCodeLength }, set: { settings.codeLength = $0 }),
                                in: 4...8)
                            if !settings.completionEnabled {
                                Toggle("Validated code wave", isOn: $settings.codeWave)
                            }
                        }
                        Stepper(
                            settings.limit == 0 ? "No limit" : "Limit \(settings.limit)",
                            value: $settings.limit, in: 0...250)
                    }.padding(.top, 8)
                }
                GroupBox("SwiftUI") {
                    VStack(alignment: .leading, spacing: 10) {
                        Toggle("Full view", isOn: $full)
                        ScrollView(.horizontal) {
                            Text(verbatim: source).font(.footnote.monospaced()).textSelection(.enabled)
                                .accessibilityIdentifier("studioSource")
                                .fixedSize()
                        }
                        Button {
                            copy()
                        } label: {
                            Label(
                                copied ? "Copied" : "Copy Swift",
                                systemImage: copied ? "checkmark" : "doc.on.doc")
                        }
                    }.padding(.top, 8)
                }
            }.frame(maxWidth: 680).padding()
        }
        #if os(iOS)
            .scrollDismissesKeyboard(.immediately)
        #endif
        .navigationTitle("CraftedTextField")
        .onChange(of: settings.language) { _, language in settings.rtl = language == .ar }
        .onChange(of: settings.preset) { _, _ in
            // Keep a secret from flowing to a subsequent ordinary preset.
            drafts.removeAll()
            control.resetValidation()
            if settings.isCode && ![.automatic, .above, .hidden].contains(settings.title) {
                settings.title = .automatic
            }
        }
        .onChange(of: source) { _, _ in copied = false }
    }
    private func metric(
        _ name: String, value: Binding<Double?>, defaultValue: Double, range: ClosedRange<Double>, step: Double
    ) -> some View {
        VStack(alignment: .leading) {
            Toggle(
                name,
                isOn: Binding(
                    get: { value.wrappedValue != nil },
                    set: { value.wrappedValue = $0 ? defaultValue : nil }))
            if let current = value.wrappedValue {
                Stepper(
                    "\(current.formatted()) pt",
                    value: Binding(
                        get: { value.wrappedValue ?? defaultValue }, set: { value.wrappedValue = $0 }),
                    in: range, step: step)
            }
        }
    }

    private func choice<T: CaseIterable & RawRepresentable & Hashable>(_ title: String, _ binding: Binding<T>)
        -> some View where T.RawValue == String
    {
        Picker(title, selection: binding) {
            ForEach(Array(T.allCases), id: \.self) { option in Text(verbatim: option.rawValue).tag(option) }
        }.pickerStyle(.menu)
    }
    private func copy() {
        let generated = source
        #if os(macOS)
            NSPasteboard.general.clearContents()
            copied = NSPasteboard.general.setString(generated, forType: .string)
        #elseif canImport(UIKit)
            UIPasteboard.general.string = generated
            copied = true
        #endif
    }
}

struct ShowcasePreviews: PreviewProvider {
    static var previews: some View {
        Group {
            Showcase().previewDisplayName("Studio")
            Gallery { _, _, _, _ in }.preferredColorScheme(.dark).previewDisplayName("Gallery")
            MotionGallery().previewDisplayName("Motion")
            FormLab().environment(\.locale, Locale(identifier: "bn")).previewDisplayName("বাংলা")
            FormLab().environment(\.locale, Locale(identifier: "ar")).environment(
                \.layoutDirection, .rightToLeft
            ).previewDisplayName("العربية")
        }
    }
}
