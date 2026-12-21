import Foundation

/// A message keeps its localization provenance until display.
public enum CraftedText: Sendable, Equatable, ExpressibleByStringLiteral {
    /// Display the exact text provided by the host.
    case verbatim(String)
    /// Resolve a localized host resource while retaining its bundle.
    case resource(LocalizedStringResource)
    /// Resolve a package key with integer substitutions for the current locale.
    case package(String, [Int] = [])

    /// Interpret a literal as verbatim text.
    public init(stringLiteral value: String) { self = .verbatim(value) }

    /// Looks up bundled or host strings using the current SwiftUI locale.
    public func resolve(_ locale: Locale, overrides: [String: String] = [:]) -> String {
        switch self {
        case .verbatim(let string): return string
        case .resource(var resource):
            resource.locale = locale
            return String(localized: resource)
        case .package(let key, let args):
            let language = locale.language.languageCode?.identifier ?? "en"
            let dictionary = Strings.tables[language] ?? Strings.tables["en"] ?? [:]
            var output = overrides[key] ?? dictionary[key] ?? Strings.tables["en"]?[key] ?? key
            for (index, number) in args.enumerated() {
                output = output.replacingOccurrences(
                    of: "{\(index)}", with: number.formatted(.number.locale(locale).grouping(.never)))
            }
            return output
        }
    }
}

enum Strings {
    static let tables: [String: [String: String]] = {
        var result: [String: [String: String]] = [:]
        for lang in ["en", "bn", "ar"] {
            if let path = Bundle.module.url(
                forResource: "Localizable", withExtension: "strings", subdirectory: nil, localization: lang),
                let data = try? Data(contentsOf: path),
                let dictionary = try? PropertyListSerialization.propertyList(from: data, format: nil)
                    as? [String: String]
            {
                result[lang] = dictionary
            }
        }
        return result
    }()
    static func errors(_ count: Int, locale: Locale) -> CraftedText {
        let ar = locale.language.languageCode?.identifier == "ar"
        let suffix =
            count == 1
            ? "one" : ar && count == 2 ? "two" : ar && (3...10).contains(count % 100) ? "few" : "other"
        return .package("errors." + suffix, [count])
    }
}
