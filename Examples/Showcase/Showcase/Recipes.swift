import CraftedTextField
import SwiftUI

enum Recipe: String, CaseIterable {
    case profile = "Profile"
    case receipt = "Receipt email"
    case signIn = "Sign in"
    case registration = "Register and confirm"
    case otp = "One-time code"
    case pin = "Masked PIN"
    case amount = "BDT amount"
    case search = "Local search"
    case notes = "Multiline notes"
    case reference = "Reference pattern"
    case availability = "Slow availability check"
    case brand = "Custom style and slots"
    case website = "Website"
    case phone = "Local phone number"
}

struct RecipeList: View {
    var body: some View {
        List {
            NavigationLink("Interactive phone and dropdown") { InteractionRecipe() }
            ForEach(Recipe.allCases, id: \.self) { item in
                NavigationLink(item.rawValue) { RecipeView(item: item) }
            }
            NavigationLink("50-field performance lab") { StressLab() }
        }.navigationTitle("Recipes")
    }
}

struct BrandBorder: CraftedFieldStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.content
            .padding(.horizontal, 16)
            .frame(minHeight: 56)
            .background(.background, in: RoundedRectangle(cornerRadius: 14))
            .overlay {
                RoundedRectangle(cornerRadius: 14)
                    .strokeBorder(configuration.resolvedEdge, lineWidth: configuration.isFocused ? 2 : 1)
                    .allowsHitTesting(false)
            }
    }
}

private actor Directory {
    private var requests = 0
    func isAvailable(_ value: String) async throws -> Bool {
        requests += 1
        let first = requests == 1
        // A deliberately uncooperative fake response. The library still discards it.
        if first {
            await Task.detached { try? await Task.sleep(for: .seconds(2)) }.value
        } else {
            try await Task.sleep(for: .milliseconds(180))
        }
        return !["admin", "maya", "swift"].contains(value.lowercased())
    }
}
private struct RecipeView: View {
    let item: Recipe
    @State private var draft = ""
    @State private var confirmation = ""
    @State private var result = ""
    @State private var directory = Directory()
    @State private var help = false
    var body: some View {
        ScrollView {
            CraftedForm {
                fields
                if !result.isEmpty { Text(verbatim: result).font(.callout).foregroundStyle(.secondary) }
                CraftedSubmitButton("Check input") { result = "All local checks passed." }
            }
            .craftedValidation(.onBlur)
            .craftedHaptics(.automatic)
            .padding().frame(maxWidth: 560)
        }.navigationTitle(item.rawValue)
            .onChange(of: draft) { _, _ in if item != .otp && item != .search { result = "" } }
            .alert("Account label", isPresented: $help) {
                Button("OK") {}
            } message: {
                Text("Choose a short, memorable label.")
            }
    }
    @ViewBuilder var fields: some View {
        switch item {
        case .profile:
            CraftedTextField.name(text: $draft).craftedStyle(.tile).craftedRequired()
            CraftedTextField.email(text: $confirmation).craftedStyle(.orbit)
        case .receipt:
            CraftedTextField.email(text: $draft).craftedRequired().craftedStyle(.orbit).craftedHelper(
                "We’ll send your receipt here.")
        case .signIn:
            CraftedTextField.email(text: $draft).craftedRequired()
            CraftedTextField.password(text: $confirmation).craftedRequired()
        case .registration:
            CraftedTextField.newPassword(text: $draft).craftedRequired().craftedHelper(
                "Use 8 characters, a number and an uppercase letter.")
            CraftedTextField.confirm(text: $confirmation, matching: draft).craftedRequired()
        case .otp:
            Text("Paste ০১ ২৩-৪৫ into the field. Completion checks length only.")
            CraftedTextField.otp(text: $draft) { result = "Six digits entered." }.craftedRequired()
                .onChange(of: draft.count) { _, length in if length != 6 { result = "" } }
        case .pin:
            CraftedTextField.pin(text: $draft).craftedRequired()
        case .amount:
            CraftedTextField.amount(text: $draft, currency: "BDT").craftedStyle(.ledger).craftedRequired()
                .environment(\.locale, Locale(identifier: "en_US"))
        case .search:
            CraftedTextField.search(text: $draft) { query in
                let list = ["Dhaka", "Dubai", "Delhi", "Dublin"].filter {
                    $0.localizedCaseInsensitiveContains(query)
                }
                await MainActor.run {
                    guard !Task.isCancelled else { return }
                    result = query.isEmpty ? "" : list.joined(separator: ", ")
                }
            }.craftedStyle(.searchBar)
        case .notes:
            CraftedTextField.multiline(text: $draft).craftedLimit(120, mode: .hard)
        case .reference:
            CraftedTextField("Reference", text: $draft, prompt: "AB-1234").craftedRequired()
                .craftedRules([.regex(#"[A-Z]{2}-[0-9]{4}"#, message: "Use AB-1234 format.")]).craftedStyle(
                    .rail)
        case .availability:
            Text(
                "Enter admin, wait for Checking, then replace it with a different name. The first response arrives late."
            )
            let client = directory
            CraftedTextField.username(text: $draft)
                .craftedRules([
                    .async(id: "local.directory") { value in
                        let free = try await client.isAvailable(value)
                        return free ? .valid : .invalid("That name is taken.")
                    }
                ])
                .craftedValidation(.onChange).craftedRequired()
        case .brand:
            CraftedTextField("Account label", text: $draft)
                .craftedLeading { Image(systemName: "tag").accessibilityHidden(true) }
                .craftedTrailing { Button("Help") { help = true }.frame(minHeight: 44) }
                .craftedFieldStyle(BrandBorder())
                .craftedLimit(40, mode: .soft, showsCounter: true)
        case .website: CraftedTextField.url(text: $draft).craftedRequired()
        case .phone: CraftedTextField.phone(text: $draft, prefix: "+880", digits: 10).craftedStyle(.split)
        }
    }
}

struct FormLab: View {
    @StateObject private var control = CraftedFormController()
    @State private var email = ""
    @State private var password = ""
    @State private var includeName = false
    @State private var name = ""
    @State private var enabled = true
    @State private var submits = 0
    @FocusState private var focus: Slot?
    enum Slot: Hashable { case email, password }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Toggle("Include name", isOn: $includeName)
                Toggle("Enable email", isOn: $enabled)
                CraftedForm(control: control) {
                    if includeName {
                        CraftedTextField.name(text: $name).craftedID("name", order: 0).craftedRequired()
                    }
                    CraftedTextField.email(text: $email)
                        .craftedID("email", order: 1).craftedRequired().craftedFocused($focus, equals: .email)
                        .disabled(!enabled).accessibilityIdentifier("email")
                    CraftedTextField.password(text: $password)
                        .craftedID("password", order: 2).craftedRequired().craftedFocused(
                            $focus, equals: .password)
                    CraftedSubmitButton("Continue") { submits += 1 }
                }.craftedHaptics(.validation)
                Text("Accepted submissions \(submits)").font(.footnote.monospacedDigit())
                Button("Simulate external error") {
                    if let rev = control.revision(for: "email") {
                        control.setError("Choose another address.", for: "email", revision: rev)
                    }
                }
                Button("Reset validation") { control.resetValidation() }
                Button("Reset values") { control.resetToInitialValues() }
            }.padding().frame(maxWidth: 580)
        }.navigationTitle("Form lab")
    }
}

private struct StressLab: View {
    @State private var values = Array(repeating: "", count: 50)
    var body: some View {
        ScrollView {
            CraftedForm {
                ForEach(values.indices, id: \.self) { index in
                    CraftedTextField("Field \(index+1)", text: $values[index])
                        .craftedID("field-\(index)", order: index)
                        .craftedValidation(.onChange)
                        .craftedLimit(120, mode: .soft)
                }
            }.padding()
        }
    }
}

struct RecipePreviews: PreviewProvider {
    static var previews: some View {
        ForEach(Recipe.allCases, id: \.self) { item in RecipeView(item: item).previewDisplayName(item.rawValue)
        }
    }
}

/// A compact example of a floating selector over real sibling fields, plus a configurable phone and PIN.
private struct InteractionRecipe: View {
    @State private var phone = ""
    @State private var country = CraftedPhoneCountry.common[0]
    @State private var city = ""
    @State private var note = ""
    @State private var pin = ""
    @State private var maskSize = CraftedPINMaskSize.medium
    @State private var maskSymbol = CraftedPINMaskSymbol.dot
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                CraftedTextField.phone(text: $phone, country: $country)
                    .craftedStyle(.outline).craftedClear(.always)
                CraftedComboBox("City", text: $city, options: ["Dhaka", "Tokyo", "Berlin", "Sydney"])
                    .craftedStyle(.outline).craftedComboStyle(.stacked).craftedComboDropdown(.floating)
                    .craftedClear(.always)
                Text("Next field").font(.subheadline.weight(.semibold)).accessibilityIdentifier(
                    "interaction-next")
                CraftedTextField("Notes", text: $note).craftedStyle(.outline).craftedRequired()
                CraftedTextField.pin(text: $pin).craftedCodeCellStyle(.outline)
                    .craftedPINMask(size: maskSize, symbol: maskSymbol).craftedCompletionAnimation(.centerOut)
                Picker("PIN mask size", selection: $maskSize) {
                    ForEach(CraftedPINMaskSize.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                }
                Picker("PIN mask symbol", selection: $maskSymbol) {
                    ForEach(CraftedPINMaskSymbol.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                }
            }
            .padding().frame(maxWidth: 560)
        }
        .navigationTitle("Interactive inputs")
    }
}
