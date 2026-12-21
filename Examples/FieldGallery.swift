import CraftedTextField
import SwiftUI

/// Copy this whole file into an app target with the local package linked.
struct FieldGallery: View {
    @State private var choice = 0
    private let titles = [
        "Sign up", "Password", "One-time code", "Username", "Custom regex",
        "Phone number", "Currency", "Autocomplete", "Tags", "Multiline",
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Picker("Example", selection: $choice) {
                    ForEach(titles.indices, id: \.self) { index in
                        Text(titles[index]).tag(index)
                    }
                }
                switch choice {
                case 0: SignUpExample()
                case 1: PasswordExample()
                case 2: CodeExample()
                case 3: UsernameExample()
                case 4: RegexExample()
                case 5: PhoneExample()
                case 6: CurrencyExample()
                case 7: SearchExample()
                case 8: TagsExample()
                default: NoteExample()
                }
            }
            .padding()
            .frame(maxWidth: 500)
        }
    }
}

struct FieldGalleryPreviews: PreviewProvider {
    static var previews: some View {
        Group {
            FieldGallery()
            VStack(spacing: 20) {
                CraftedTextField("Rail", text: .constant("")).craftedStyle(.rail)
                CraftedTextField("Floating Edge", text: .constant("")).craftedStyle(.floatingEdge)
                CraftedTextField("Floating Edge", text: .constant("Example")).craftedStyle(.floatingEdge)
            }
            .padding()
            .previewDisplayName("Rail and Floating Edge")
        }
    }
}

private struct SignUpExample: View {
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var passed = false

    var body: some View {
        CraftedForm("Continue") {
            CraftedTextField.name($name)
            CraftedTextField.email($email)
            CraftedTextField.password($password)
        } onValid: {
            passed = true
        }
        .alert("Looks good", isPresented: $passed) {
            Button("OK") {}
        }
        .padding()
    }
}

private struct PasswordExample: View {
    @State private var password = ""
    @State private var confirm = ""
    @State private var passed = false

    var body: some View {
        CraftedForm("Validate") {
            CraftedTextField.password($password)
            CraftedTextField.confirm($confirm, matching: password)
        } onValid: {
            passed = true
        }
        .alert("Looks good", isPresented: $passed) {
            Button("OK") {}
        }
        .padding()
    }
}

private struct CodeExample: View {
    @State private var otp = ""
    @State private var passed = false

    var body: some View {
        CraftedForm("Validate") {
            CraftedTextField.otp($otp)
        } onValid: {
            passed = true
        }
        .alert("Looks good", isPresented: $passed) {
            Button("OK") {}
        }
        .padding()
    }
}

private struct UsernameExample: View {
    @State private var username = ""
    @State private var passed = false

    var body: some View {
        CraftedForm("Validate") {
            CraftedTextField.username($username) { value in
                ["admin", "maya", "swift"].contains(value.lowercased())
                    ? "This username is taken." : nil
            }
        } onValid: {
            passed = true
        }
        .alert("Looks good", isPresented: $passed) {
            Button("OK") {}
        }
        .padding()
    }
}

private struct RegexExample: View {
    @State private var code = ""
    @State private var passed = false

    var body: some View {
        CraftedForm("Validate") {
            CraftedTextField(
                "Product code", text: $code,
                rule: .pattern("^[A-Z]{2}-[0-9]{4}$"))
        } onValid: {
            passed = true
        }
        .alert("Looks good", isPresented: $passed) {
            Button("OK") {}
        }
        .padding()
    }
}

private struct PhoneExample: View {
    @State private var phone = ""
    @State private var passed = false

    var body: some View {
        CraftedForm("Validate") {
            CraftedTextField.phone($phone, prefix: "+880")
        } onValid: {
            passed = true
        }
        .alert("Looks good", isPresented: $passed) {
            Button("OK") {}
        }
        .padding()
    }
}

private struct CurrencyExample: View {
    @State private var amount = ""
    @State private var passed = false

    var body: some View {
        CraftedForm("Validate") {
            CraftedTextField.amount($amount, currency: "BDT")
        } onValid: {
            passed = true
        }
        .alert("Looks good", isPresented: $passed) {
            Button("OK") {}
        }
        .padding()
    }
}

private struct SearchExample: View {
    @State private var city = ""
    let cities = ["Dhaka", "Kyoto", "London", "Paris"]

    var body: some View {
        VStack(alignment: .leading) {
            CraftedTextField.search($city)
            ForEach(cities.filter { city.isEmpty || $0.localizedCaseInsensitiveContains(city) }, id: \.self) {
                item in
                Button(item) { city = item }
            }
        }
        .padding()
    }
}

private struct TagsExample: View {
    @State private var tag = ""
    @State private var topics = ["SwiftUI", "iOS"]

    var body: some View {
        VStack(alignment: .leading) {
            ForEach(topics, id: \.self) { topic in
                Button(topic) { topics.removeAll { $0 == topic } }
            }
            CraftedTextField(
                "Topic", text: $tag,
                rule: .required)
            Button("Add tag") {
                let value = tag.trimmingCharacters(in: .whitespacesAndNewlines)
                guard !value.isEmpty, topics.count < 6,
                    !topics.contains(where: { $0.lowercased() == value.lowercased() })
                else { return }
                topics.append(value)
                tag = ""
            }
        }
        .padding()
    }
}

private struct NoteExample: View {
    @State private var note = ""
    @State private var passed = false

    var body: some View {
        CraftedForm("Validate") {
            CraftedTextField.notes($note)
        } onValid: {
            passed = true
        }
        .alert("Looks good", isPresented: $passed) {
            Button("OK") {}
        }
        .padding()
    }
}
