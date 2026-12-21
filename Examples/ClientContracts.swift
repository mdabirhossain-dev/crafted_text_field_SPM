import CraftedTextField
import SwiftUI

/// A client build fixture compiled without @testable or access to package internals.
struct ClientContracts: View {
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmation = ""
    @State private var amount = ""
    @State private var code = ""
    @State private var query = ""
    @State private var status = CraftedStatus.neutral
    @State private var editor = CraftedFieldControl()
    @StateObject private var form = CraftedFormController()
    @FocusState private var focus: Slot?
    @FocusState private var hasFocus: Bool
    enum Slot: Hashable { case email, amount }

    let reserved: CraftedRule = .custom(id: "handle.reserved") { text in
        text.lowercased() == "admin" ? .invalid("Choose another name.") : .valid
    }
    let availability: CraftedRule = .async(id: "handle.available") { value in
        try Task.checkCancellation()
        return value.isEmpty ? .invalid("Choose a name.") : .valid
    }

    var body: some View {
        CraftedForm(control: form, scrollTo: { _ in }) {
            CraftedTextField.name(text: $name).craftedTitle(.shrinkUp).craftedStyle(.trace)
                .craftedLeading { Image(systemName: "tag").accessibilityHidden(true) }
                .craftedTrailing { Button("Help") {} }
                .craftedRules([reserved, availability], replace: true)
                .craftedLimit(40, mode: .soft, showsCounter: true)
                .craftedMessage(.advisory("Public label"))
                .craftedSensitive(false)
            CraftedTextField.email(text: $email)
                .craftedID("email", order: 0).craftedRequired()
                .craftedFocused($focus, equals: .email)
                .craftedPrompt("Someone@example.com").craftedHelper(nil)
                .craftedClear(.never).craftedUndo(true, duration: .seconds(3))
                .craftedStatus($status).craftedControl(editor)
                .craftedConfiguration(.init(style: .tile, size: .regular, clear: .whileEditing))
            CraftedTextField.password(text: $password).craftedReveal(false)
            CraftedTextField.newPassword(text: $password, rules: [.password(symbol: true)])
            CraftedTextField.confirm(text: $confirmation, matching: password)
            CraftedTextField.amount(text: $amount, currency: "BDT")
                .craftedFocused($focus, equals: .amount).craftedStyle(.ledger)
            CraftedTextField.otp(text: $code, length: 6).craftedCodeWave().craftedHaptics(.automatic)
            CraftedTextField.pin(text: $code, length: 6)
            CraftedTextField.search(text: $query).craftedFocused($hasFocus).craftedStyle(.searchGlow)
            CraftedTextField(localized: "Host title", text: $query, prompt: "Find")
                .craftedLeading("ID").craftedTrailing("BDT").craftedReadOnly()
            CraftedTextField(verbatim: "Reference", text: $query).craftedFieldStyle(ClientBorder())
            CraftedSubmitButton("Continue") {}
        }.craftedTheme(CraftedTheme()).craftedValidation(.onBlur).craftedSize(.regular)
            .craftedOnEvent { _ in }.craftedFeedbackSink { _ in }.craftedMotion(.spring)
            .craftedMetrics(.init(height: 56, spacing: 10, stroke: 1))
    }
}

struct ClientBorder: CraftedFieldStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.content.padding(.horizontal, 16).frame(minHeight: 56)
            .background(.background, in: RoundedRectangle(cornerRadius: 14))
            .overlay {
                RoundedRectangle(cornerRadius: 14)
                    .strokeBorder(configuration.resolvedEdge, lineWidth: configuration.isFocused ? 2 : 1)
                    .allowsHitTesting(false)
            }
    }
}

struct DestinationPreviews: PreviewProvider {
    static var previews: some View {
        #if os(watchOS)
            CraftedTextField.otp(text: .constant("")).previewDisplayName("Grouped code")
        #elseif os(tvOS)
            CraftedTextField.email(text: .constant("")).previewDisplayName("Remote entry")
        #elseif os(visionOS)
            CraftedTextField.name(text: .constant("")).craftedStyle(.material).previewDisplayName(
                "Spatial entry")
        #else
            Group {
                ClientContracts().frame(width: 358).previewDisplayName("Phone")
                ClientContracts().frame(width: 620).previewDisplayName("Tablet or Mac")
                ClientContracts().frame(width: 290).dynamicTypeSize(.accessibility3).previewDisplayName(
                    "Accessibility")
            }
        #endif
    }
}

struct StyleComparison: View {
    @State private var name = ""
    @State private var city = ""
    @State private var team = ""

    var body: some View {
        VStack(spacing: 20) {
            CraftedTextField("Full name", text: $name)
                .craftedStyle(.splitTrace)
                .craftedTitle(.shrinkUp)
                .craftedMetrics(.init(radius: 18, stroke: 1.25))
            CraftedTextField("City", text: $city)
                .craftedStyle(.centerUnderline)
                .craftedTitle(.slideUp)
            CraftedTextField("Team", text: $team)
                .craftedStyle(.trace)
                .craftedTitle(.floating)
        }
        .craftedMotion(.smooth)
    }
}

struct MotionPreviews: PreviewProvider {
    static var previews: some View {
        Group {
            StyleComparison().frame(width: 358).previewDisplayName("Combined motion")
            StyleComparison().frame(width: 290).dynamicTypeSize(.accessibility3)
                .environment(\.locale, Locale(identifier: "ar"))
                .environment(\.layoutDirection, .rightToLeft)
                .previewDisplayName("Accessibility and RTL")
        }
    }
}

struct ComponentContracts: View {
    @State private var tags = ["Swift"]
    @State private var document = NSAttributedString(string: "")
    @State private var city = ""
    @State private var query = ""
    @State private var otp = ""
    @State private var pin = ""

    var body: some View {
        VStack {
            CraftedTokenInput("Skills", tokens: $tags, maximum: 8, chipStyle: .outlined)
                .craftedStyle(.trace)
            CraftedRichTextEditor("Notes", text: $document)
                .craftedStyle(.floatingEdge)
            CraftedComboBox("City", text: $city, options: ["Dhaka", "Tokyo"], match: .prefix)
                .craftedStyle(.splitTrace)
            CraftedSearchBar(text: $query, onSubmit: { _ in })
                .craftedStyle(.searchGlow)
            CraftedTextField.otp(text: $otp).craftedCodeCellStyle(.underline)
            CraftedTextField.pin(text: $pin).craftedCodeCellStyle(.connected)
        }
    }
}
