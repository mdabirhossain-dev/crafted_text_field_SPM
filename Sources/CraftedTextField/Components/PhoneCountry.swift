import SwiftUI

/// National-number display metadata. The grouping is a presentation hint, not a numbering-plan validator.
public struct CraftedPhoneCountry: Hashable, Identifiable, Sendable {
    public let region: String
    public let callingCode: String
    public let groups: [Int]
    public var id: String { region }
    public init(region: String, callingCode: String, groups: [Int] = [3, 3, 4]) {
        self.region = region.uppercased()
        self.callingCode = "+" + Digits.convert(callingCode)
        self.groups = groups.filter { $0 > 0 }
    }
    public var flag: String {
        guard region.utf8.count == 2, region.utf8.allSatisfy({ (65...90).contains($0) }) else { return "🌐" }
        return String(String.UnicodeScalarView(region.utf8.compactMap { UnicodeScalar(127_397 + Int($0)) }))
    }
    public func name(in locale: Locale) -> String {
        locale.localizedString(forRegionCode: region) ?? region
    }
    /// Formats the supplied national digits without truncating them. Additional digits remain visible.
    public func formatted(_ digits: String) -> String {
        let digits = Digits.convert(digits)
        var offset = 0
        var parts: [String] = []
        var grouping = groups
        // Preserve an explicitly entered Bangladesh national trunk zero in the raw draft.
        if region == "BD", digits.hasPrefix("0"), grouping.first == 4 { grouping[0] = 5 }
        for group in grouping where offset < digits.count {
            let end = offset + min(group, digits.count - offset)
            parts.append(String(digits.dropFirst(offset).prefix(end - offset)))
            offset = end
        }
        if offset < digits.count { parts.append(String(digits.dropFirst(offset))) }
        return parts.joined(separator: " ")
    }
    /// Bangladesh, US, UK and widely used international destinations. Supply your own list to extend it.
    public static let common: [Self] = [
        .init(region: "BD", callingCode: "+880", groups: [4, 3, 3]),
        .init(region: "US", callingCode: "+1"), .init(region: "CA", callingCode: "+1"),
        .init(region: "GB", callingCode: "+44", groups: [4, 3, 3]),
        .init(region: "IN", callingCode: "+91", groups: [5, 5]),
        .init(region: "PK", callingCode: "+92"), .init(region: "NP", callingCode: "+977"),
        .init(region: "LK", callingCode: "+94", groups: [2, 3, 4]),
        .init(region: "BT", callingCode: "+975", groups: [2, 3, 3]),
        .init(region: "MV", callingCode: "+960", groups: [3, 4]),
        .init(region: "AF", callingCode: "+93", groups: [2, 3, 4]),
        .init(region: "AE", callingCode: "+971", groups: [2, 3, 4]),
        .init(region: "SA", callingCode: "+966", groups: [2, 3, 4]),
        .init(region: "QA", callingCode: "+974", groups: [4, 4]),
        .init(region: "KW", callingCode: "+965", groups: [4, 4]),
        .init(region: "OM", callingCode: "+968", groups: [4, 4]),
        .init(region: "BH", callingCode: "+973", groups: [4, 4]),
        .init(region: "JO", callingCode: "+962", groups: [2, 3, 4]),
        .init(region: "TR", callingCode: "+90"), .init(region: "EG", callingCode: "+20", groups: [2, 4, 4]),
        .init(region: "SG", callingCode: "+65", groups: [4, 4]),
        .init(region: "MY", callingCode: "+60", groups: [2, 4, 4]),
        .init(region: "ID", callingCode: "+62", groups: [3, 4, 4]),
        .init(region: "TH", callingCode: "+66", groups: [2, 3, 4]),
        .init(region: "VN", callingCode: "+84", groups: [3, 3, 3]),
        .init(region: "PH", callingCode: "+63"), .init(region: "MM", callingCode: "+95", groups: [2, 3, 4]),
        .init(region: "KH", callingCode: "+855", groups: [2, 3, 3]),
        .init(region: "CN", callingCode: "+86", groups: [3, 4, 4]),
        .init(region: "HK", callingCode: "+852", groups: [4, 4]),
        .init(region: "TW", callingCode: "+886", groups: [3, 3, 3]),
        .init(region: "JP", callingCode: "+81", groups: [2, 4, 4]),
        .init(region: "KR", callingCode: "+82", groups: [2, 4, 4]),
        .init(region: "AU", callingCode: "+61", groups: [3, 3, 3]),
        .init(region: "NZ", callingCode: "+64", groups: [2, 3, 4]),
        .init(region: "DE", callingCode: "+49", groups: [3, 4, 4]),
        .init(region: "FR", callingCode: "+33", groups: [1, 2, 2, 2, 2]),
        .init(region: "IT", callingCode: "+39", groups: [3, 3, 4]),
        .init(region: "ES", callingCode: "+34", groups: [3, 3, 3]),
        .init(region: "PT", callingCode: "+351", groups: [3, 3, 3]),
        .init(region: "NL", callingCode: "+31", groups: [1, 4, 4]),
        .init(region: "BE", callingCode: "+32", groups: [3, 2, 2, 2]),
        .init(region: "CH", callingCode: "+41", groups: [2, 3, 2, 2]),
        .init(region: "AT", callingCode: "+43", groups: [3, 3, 4]),
        .init(region: "SE", callingCode: "+46", groups: [2, 3, 2, 2]),
        .init(region: "NO", callingCode: "+47", groups: [3, 2, 3]),
        .init(region: "DK", callingCode: "+45", groups: [2, 2, 2, 2]),
        .init(region: "FI", callingCode: "+358", groups: [2, 3, 4]),
        .init(region: "IE", callingCode: "+353", groups: [2, 3, 4]),
        .init(region: "PL", callingCode: "+48", groups: [3, 3, 3]),
        .init(region: "GR", callingCode: "+30"), .init(region: "RO", callingCode: "+40", groups: [3, 3, 3]),
        .init(region: "UA", callingCode: "+380", groups: [2, 3, 2, 2]),
        .init(region: "ZA", callingCode: "+27", groups: [2, 3, 4]),
        .init(region: "NG", callingCode: "+234"), .init(region: "KE", callingCode: "+254", groups: [3, 3, 3]),
        .init(region: "GH", callingCode: "+233", groups: [2, 3, 4]),
        .init(region: "MA", callingCode: "+212", groups: [3, 3, 3]),
        .init(region: "ET", callingCode: "+251", groups: [2, 3, 4]),
        .init(region: "BR", callingCode: "+55", groups: [2, 5, 4]),
        .init(region: "MX", callingCode: "+52", groups: [2, 4, 4]),
        .init(region: "AR", callingCode: "+54", groups: [2, 4, 4]),
        .init(region: "CL", callingCode: "+56", groups: [1, 4, 4]),
        .init(region: "CO", callingCode: "+57"),
    ]
    public static func preferred(in locale: Locale, from countries: [Self] = common) -> Self? {
        countries.first { $0.region == locale.region?.identifier } ?? countries.first
    }
}

struct PhoneCountryList: View {
    let countries: [CraftedPhoneCountry]
    let selected: CraftedPhoneCountry
    let palette: CraftedPalette
    let choose: (CraftedPhoneCountry) -> Void
    @Environment(\.locale) private var locale
    @State private var query = ""
    private var filtered: [CraftedPhoneCountry] {
        countries.filter {
            query.isEmpty || $0.name(in: locale).localizedCaseInsensitiveContains(query)
                || $0.callingCode.contains(query) || $0.region.localizedCaseInsensitiveContains(query)
        }.sorted { $0.name(in: locale).localizedCompare($1.name(in: locale)) == .orderedAscending }
    }
    var body: some View {
        VStack(spacing: 5) {
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass").foregroundStyle(palette.secondary)
                TextField(CraftedText.package("country.find").resolve(locale), text: $query)
                    .plainEditor()
                if !query.isEmpty {
                    Button {
                        query = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill").foregroundStyle(palette.secondary)
                            .frame(minWidth: 44, minHeight: 44)
                    }.buttonStyle(.plain).accessibilityLabel(
                        CraftedText.package("action.clear").resolve(locale))
                }
            }
            .padding(10).background(palette.well, in: RoundedRectangle(cornerRadius: 10))
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(filtered) { country in
                        Button {
                            choose(country)
                        } label: {
                            HStack(spacing: 10) {
                                Text(country.flag).font(.title3)
                                Text(country.name(in: locale)).foregroundStyle(palette.ink)
                                Spacer(minLength: 4)
                                Text(country.callingCode).monospacedDigit().foregroundStyle(palette.secondary)
                                if country == selected {
                                    Image(systemName: "checkmark").foregroundStyle(palette.accent)
                                }
                            }
                            .padding(.horizontal, 10).frame(minHeight: 44)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityAddTraits(country == selected ? .isSelected : [])
                    }
                }
            }
            .frame(height: min(220, CGFloat(max(1, filtered.count)) * 44))
        }
        .padding(8)
        .background(palette.surface, in: RoundedRectangle(cornerRadius: 14))
        .overlay { RoundedRectangle(cornerRadius: 14).strokeBorder(palette.edge).allowsHitTesting(false) }
        .shadow(color: .black.opacity(0.16), radius: 10, y: 5)
    }
}

/// Pure editing policy; never carries a String.Index from one display snapshot to another.
enum NationalPhoneEdit {
    static func apply(
        old: String, proposed: String, country: CraftedPhoneCountry, countries: [CraftedPhoneCountry]
    )
        -> (digits: String, country: CraftedPhoneCountry)
    {
        let currentDisplay = country.formatted(old)
        var raw = Digits.convert(proposed)
        var resolved = country
        if proposed.trimmingCharacters(in: .whitespaces).hasPrefix("+") {
            let candidates = countries.sorted { $0.callingCode.count > $1.callingCode.count }
            let match =
                raw.hasPrefix(Digits.convert(country.callingCode))
                ? country : candidates.first { raw.hasPrefix(Digits.convert($0.callingCode)) }
            if let match {
                raw = String(raw.dropFirst(Digits.convert(match.callingCode).count))
                resolved = match
            }
        }
        // Deleting a grouping separator should remove the preceding digit rather than reinsert it forever.
        if raw == old, proposed.count < currentDisplay.count, !raw.isEmpty {
            let difference = zip(currentDisplay, proposed).prefix { $0.0 == $0.1 }.count
            let digitsBefore = Digits.convert(String(currentDisplay.prefix(difference))).count
            if (1...raw.count).contains(digitsBefore) {
                raw.remove(at: raw.index(raw.startIndex, offsetBy: digitsBefore - 1))
            }
        }
        return (raw, resolved)
    }
}

struct PhoneEditSnapshot {
    let display: String
    let caretUTF16: Int

    /// Convert an ordinal digit position to an offset in the newly formatted display.
    static func make(display: String, digitCaret: Int) -> Self {
        guard digitCaret > 0 else { return .init(display: display, caretUTF16: 0) }
        var digits = 0
        var offset = 0
        for character in display {
            if character.isNumber {
                if digits == digitCaret { break }
                digits += 1
            }
            offset += String(character).utf16.count
        }
        return .init(display: display, caretUTF16: offset)
    }
}
