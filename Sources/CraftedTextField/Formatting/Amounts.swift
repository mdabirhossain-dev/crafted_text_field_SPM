import Foundation

/// Decimal input policy. Set a negative minimum to allow a leading minus.
public struct CraftedAmount: Sendable, Equatable {
    /// Uppercase ISO currency code for the separate prefix.
    public let currency: String
    /// Inclusive lower bound. A negative bound permits negative values.
    public let minimum: Decimal?
    /// Inclusive upper bound when present.
    public let maximum: Decimal?
    /// Maximum decimal places on input and fixed precision at rest.
    public let fractionDigits: Int

    /// Infers currency precision from ISO minor units unless explicitly supplied.
    public init(currency: String, minimum: Decimal? = 0, maximum: Decimal? = nil, fractionDigits: Int? = nil) {
        self.currency = currency.uppercased()
        self.minimum = minimum
        self.maximum = maximum
        self.fractionDigits = fractionDigits ?? Self.precision(self.currency)
    }

    static func precision(_ code: String) -> Int {
        switch code {
        case "JPY", "KRW", "VND", "CLP", "ISK", "BIF", "DJF", "GNF", "KMF", "PYG", "RWF", "UGX", "VUV", "XAF",
            "XOF", "XPF":
            0
        case "BHD", "IQD", "JOD", "KWD", "LYD", "OMR", "TND": 3
        case "CLF", "UYW": 4
        default: 2
        }
    }

    var valid: Bool {
        (0...38).contains(fractionDigits) && Locale.Currency(currency).isISOCurrency
            && (minimum ?? Decimal.leastFiniteMagnitude) <= (maximum ?? Decimal.greatestFiniteMagnitude)
    }

    /// Returns nil for incomplete drafts, illegal grouping, excess precision or policy violations.
    public func parse(_ raw: String, locale: Locale) -> Decimal? {
        guard valid, !raw.isEmpty, raw.utf8.count <= 256 else { return nil }
        // Some locales use U+2212 or include a bidi mark in the sign. Only accept a
        // sign at the start and keep arbitrary formatting characters out of digits.
        let normalized = Digits.convert(raw, filtering: false)
        let sign = normalized.prefix { !$0.isNumber }
        let negative: Bool
        switch sign {
        case "", "+": negative = false
        case "-": negative = true
        default:
            let localMinus = (-1).formatted(.number.locale(locale)).prefix { !$0.isNumber }
            guard sign == localMinus else { return nil }
            negative = true
        }
        let unsigned = normalized.dropFirst(sign.count)
        let point = locale.decimalSeparator ?? "."
        let group = locale.groupingSeparator ?? ","
        let parts = String(unsigned).components(separatedBy: point)
        guard parts.count <= 2, let head = parts.first else { return nil }
        let groups = head.components(separatedBy: group)
        guard groups.allSatisfy({ !$0.isEmpty && Digits.ascii($0) }) else { return nil }
        if groups.count > 1 {
            let secondary = Self.groupSize(locale)
            guard groups.last?.count == 3, (groups.first?.count ?? 0) <= secondary,
                groups.dropFirst().dropLast().allSatisfy({ $0.count == secondary })
            else { return nil }
        }
        let fraction = parts.count == 2 ? parts[1] : ""
        if parts.count == 2 && (fraction.isEmpty || fraction.count > fractionDigits || !Digits.ascii(fraction))
        {
            return nil
        }
        let integer = groups.joined()
        guard (integer + fraction).drop(while: { $0 == "0" }).count <= 38 else { return nil }
        let canonical = (negative ? "-" : "") + integer + (fraction.isEmpty ? "" : "." + fraction)
        guard let result = Decimal(string: canonical, locale: Locale(identifier: "en_US_POSIX")),
            minimum.map({ result >= $0 }) ?? true, maximum.map({ result <= $0 }) ?? true
        else { return nil }
        return result
    }

    private static func groupSize(_ locale: Locale) -> Int {
        let sample = 12_345_678.formatted(.number.locale(locale))
        return sample.components(separatedBy: locale.groupingSeparator ?? ",").dropLast().last?.count == 2
            ? 2 : 3
    }

    /// Displays a committed value without a duplicate currency symbol.
    public func display(_ raw: String, from source: Locale, in locale: Locale) -> String {
        guard let value = parse(raw, locale: source) else { return raw }
        return value.formatted(.number.locale(locale).precision(.fractionLength(fractionDigits)))
    }

    func draft(_ value: Decimal, in locale: Locale) -> String {
        value.formatted(
            .number.locale(locale).grouping(.never).precision(
                .fractionLength(0...max(0, min(38, fractionDigits)))))
    }
}

enum Digits {
    static func ascii(_ input: String) -> Bool { input.utf8.allSatisfy { (48...57).contains($0) } }
    static func convert(_ input: String, filtering: Bool = true) -> String {
        var output = ""
        for scalar in input.unicodeScalars {
            if scalar.properties.generalCategory == .decimalNumber, let n = scalar.properties.numericValue {
                output += String(Int(n))
            } else if !filtering {
                output.unicodeScalars.append(scalar)
            }
        }
        return output
    }
}
