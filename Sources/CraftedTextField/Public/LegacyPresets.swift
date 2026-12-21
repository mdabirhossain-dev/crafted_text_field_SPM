import SwiftUI

/// Original short calls retain the sample's required-field and Adaptive behavior.
extension CraftedTextField {
    /// Constructs the v2 name preset.
    public static func name(_ text: Binding<String>, title: String = "Full name") -> Self {
        Self(title, text: text, rule: .name)
    }

    /// Constructs the v2 email preset.
    public static func email(_ text: Binding<String>, title: String = "Email address") -> Self {
        Self(title, text: text, rule: .email)
    }

    /// Constructs the v2 password preset.
    public static func password(_ text: Binding<String>, title: String = "Password") -> Self {
        Self(title, text: text, rule: .password)
    }

    /// Constructs the v2 confirm preset.
    public static func confirm(
        _ text: Binding<String>, matching original: String, title: String = "Confirm password"
    ) -> Self {
        Self(title, text: text, rule: .confirmation(original))
    }

    /// Constructs the v2 username preset.
    public static func username(_ text: Binding<String>, title: String = "Username", check: RemoteCheck? = nil)
        -> Self
    {
        Self(title, text: text, rule: .username, check: check)
    }

    /// Constructs the v2 otp preset.
    public static func otp(_ text: Binding<String>, length: Int = 6, title: String = "Verification code")
        -> Self
    {
        Self(title, text: text, rule: .otp(length))
    }

    /// Constructs the v2 phone preset.
    public static func phone(
        _ text: Binding<String>, prefix: String, digits: Int = 10, title: String = "Phone number"
    ) -> Self {
        Self(title, text: text, rule: .phone(prefix: prefix, digits: digits))
    }

    /// Constructs the v2 amount preset.
    public static func amount(_ text: Binding<String>, currency: String, title: String = "Amount") -> Self {
        Self(title, text: text, rule: .amount(currency: currency))
    }

    /// Constructs the v2 notes preset.
    public static func notes(_ text: Binding<String>, limit: Int = 120, title: String = "Note") -> Self {
        Self(title, text: text, rule: .notes(limit: limit))
    }

    /// Constructs the v2 search preset.
    public static func search(_ text: Binding<String>, title: String = "Find a city") -> Self {
        Self(title, text: text, rule: .search)
    }

}
