import SwiftUI

/// The selectable shell designs. The sample's older spellings remain available as aliases.
public enum CraftedStyle: String, CaseIterable, Sendable {
    /// Rounded surface with a leading symbol. Tint the symbol and strengthen the perimeter on focus.
    case adaptive
    /// Group the symbol inside a 32 pt tonal rounded square. Fill the tile on focus.
    case tile
    /// Circle the symbol with a broken 30 pt ring. Turn the gap by 40° once on focus.
    case orbit
    /// Place a 4 pt stripe inside the leading edge. Extend it from 45% to at most 72% of the shell height.
    case rail
    /// Use a 48 pt tonal icon compartment with a full-height divider. Tint the compartment.
    case split
    /// Inset semicircles at both edges and a perforated divider after the symbol. Emphasize the divider.
    case ticket
    /// Draw four 12 pt open corner marks. Extend each arm to 18 pt.
    case brackets
    /// Unfilled rectangle with one 1 pt stroke. Increase to 2 pt.
    case outline
    /// Tonal well with no resting stroke. Add an inset keyline on focus.
    case filled
    /// Transparent surface with a bottom rule. Expand the accent line from the leading edge.
    case underline
    /// Move the empty label up inside the shell on focus or content. Keep a 66 pt minimum.
    case floating
    /// Set a floating caption in a cutout on the top edge. Widen the cutout to the measured title.
    case notched
    /// Fully rounded ends with 20 pt horizontal insets. Highlight the perimeter.
    case capsule
    /// Bare native text and caption. Use a 2 pt focus underline across the field.
    case plain
    /// Crisp square outline. Draw a 3 pt bottom accent on focus.
    case square
    /// Tinted surface with a diffuse focus halo and crisp foreground edge.
    case soft
    /// Raised surface with a 2 pt shadow offset. Increase elevation to 4 pt.
    case elevated
    /// Recessed well with top and leading shading. Lighten the well on focus.
    case inset
    /// Two parallel rules outside the content along the bottom. Separate them by 3 pt on focus.
    case doubleLine
    /// Four-point dashes with 3 pt gaps on the perimeter. Resolve to a solid outline.
    case dashed
    /// Round 2 pt dots along the outline. Close the gaps on focus.
    case dotted
    /// Use a two-stop accent-to-violet perimeter. Shift the emphasis toward the leading corner.
    case gradient
    /// Use native thin material over a calm surface and a keyline. Use a solid surface for reduced transparency.
    case material
    /// Use ink and surface tones for neutral and focus states. Thicken the edge and keep semantic icons.
    case monochrome
    /// Anchor a contrasting circular symbol disk inside the leading end. Enlarge the disk by 4%.
    case pillIcon
    /// Place a small title badge just above the leading edge. Fill its background on focus.
    case badge
    /// Set the title on a separate tonal strip across the top. Deepen the strip on focus.
    case banner
    /// Reserve a measured leading title column up to 35% width. Stack when less than 140 pt remains for editing.
    case inline
    /// Group a permanently visible caption and value within a 66 pt well. Highlight the caption.
    case stacked
    /// Use tabular figures and a double baseline below the value. Align numbers trailing.
    case ledger
    /// Use a monospaced value with a leading chevron. Intensify the chevron without blinking.
    case terminal
    /// Use a compact tonal capsule with a magnifier and reserved clear slot. Emphasize the lens.
    case searchBar
    /// Fold the upper trailing corner into a 12 pt triangle. Tint the fold on focus.
    case cornerFold
    /// Place a short horizontal accent tab across the top leading quarter. Grow to half width.
    case ribbon
    /// Offset a solid backing plate by 3 pt down and trailing. Bring it 2 pt closer on focus.
    case offset
    /// Use a thick tonal rectangular surround with an inset plain editing surface. Tint the surround.
    case frame
    /// Add a restrained radial wash behind the leading symbol and a solid focus keyline.
    case spotlight
    /// Slide a full-size placeholder up as soon as the binding has content.
    case slideUp
    /// Shrink the floating placeholder on a tonal surface as text arrives.
    case shrinkUp
    /// Extend a bottom rule from the center to both ends on focus.
    case centerUnderline
    /// Draw two strokes inward from the ends of the baseline.
    case splitUnderline
    /// Trace one circuit of the outline from the leading midpoint.
    case trace
    /// Run two strokes from the leading edge to meet at the trailing midpoint.
    case splitTrace
    /// Sweep a gradient around the outline starting at the bottom center.
    case gradientTrace
    /// Draw four simultaneous quarter outlines between adjacent edge midpoints.
    case cornerTrace
    /// Wash the surface with a tint that travels from the leading edge.
    case focusSweep
    /// Frame a search lens with an illuminated capsule on focus.
    case searchGlow
    /// Slide the empty caption from the editor onto the top border as focus or content arrives.
    case floatingEdge

    /// Read a current style identifier or one saved by the original 2.0 sample.
    public init?(rawValue: String) {
        switch rawValue {
        case "native": self = .plain
        case "outlined": self = .outline
        case "underlined": self = .underline
        case "floatingOutline": self = .notched
        case "rounded": self = .pillIcon
        case "minimal": self = .monochrome
        case "glass": self = .material
        case "liquidGlass": self = .spotlight
        case "gradientBorder": self = .ribbon
        case "softInset": self = .soft
        case "doubleBorder": self = .doubleLine
        case "card": self = .banner
        case "compact": self = .ledger
        case "search": self = .searchBar
        case "boxed": self = .offset
        case "segmented": self = .frame
        case "animatedBorder": self = .cornerFold
        case "glow": self = .badge
        case "bottomHighlight": self = .square
        case "custom": self = .terminal
        default:
            guard let style = Self.allCases.first(where: { $0.rawValue == rawValue }) else { return nil }
            self = style
        }
    }

    var radius: CGFloat { defaults.radius }

    /// Compatibility spelling for `plain`.
    public static let native = Self.plain
    /// Compatibility spelling for `outline`.
    public static let outlined = Self.outline
    /// Compatibility spelling for `underline`.
    public static let underlined = Self.underline
    /// Compatibility spelling for `notched`.
    public static let floatingOutline = Self.notched
    /// Compatibility spelling for `pillIcon`.
    public static let rounded = Self.pillIcon
    /// Compatibility spelling for `monochrome`.
    public static let minimal = Self.monochrome
    /// Compatibility spelling for `material`.
    public static let glass = Self.material
    /// Compatibility spelling for `spotlight`.
    public static let liquidGlass = Self.spotlight
    /// Compatibility spelling for `ribbon`.
    public static let gradientBorder = Self.ribbon
    /// Compatibility spelling for `soft`.
    public static let softInset = Self.soft
    /// Compatibility spelling for `doubleLine`.
    public static let doubleBorder = Self.doubleLine
    /// Compatibility spelling for `banner`.
    public static let card = Self.banner
    /// Compatibility spelling for `ledger`.
    public static let compact = Self.ledger
    /// Compatibility spelling for `searchBar`.
    public static let search = Self.searchBar
    /// Compatibility spelling for `offset`.
    public static let boxed = Self.offset
    /// Compatibility spelling for `frame`.
    public static let segmented = Self.frame
    /// Compatibility spelling for `cornerFold`.
    public static let animatedBorder = Self.cornerFold
    /// Compatibility spelling for `badge`.
    public static let glow = Self.badge
    /// Compatibility spelling for `square`.
    public static let bottomHighlight = Self.square
    /// Compatibility spelling for `terminal`.
    public static let custom = Self.terminal
    func resolved(for rule: FieldRule) -> Self {
        guard self == .adaptive else { return self }
        return switch rule {
        case .name: .tile
        case .email: .notched
        case .password: .square
        case .confirmation, .notes: .rail
        case .username: .orbit
        case .pattern: .brackets
        case .otp, .amount: .ticket
        case .phone: .split
        case .search: .searchBar
        default: .outline
        }
    }
}

/// sRGB palette used by the shell, slots and message row.
public struct CraftedPalette: Sendable {
    /// Screen behind fields.
    public var canvas: Color
    /// Field and title cutout.
    public var surface: Color
    /// Filled wells and icon plates.
    public var well: Color
    /// Value and primary title.
    public var ink: Color
    /// Hint, prompt, counter.
    public var secondary: Color
    /// Resting edge and controls.
    public var edge: Color
    /// Focus, caret and actions.
    public var accent: Color
    /// Secondary gradient stop.
    public var violet: Color
    /// Valid or completed.
    public var success: Color
    /// Advisory, nonblocking.
    public var warning: Color
    /// Invalid, blocking.
    public var error: Color
    /// Disabled content on well.
    public var disabled: Color
    /// Create the default light or dark sRGB palette.
    public init(dark: Bool = false) {
        canvas = Color(rgb: dark ? 0x101421 : 0xF5F7FC)
        surface = Color(rgb: dark ? 0x1B2130 : 0xFFFFFF)
        well = Color(rgb: dark ? 0x252E41 : 0xEDF1F8)
        ink = Color(rgb: dark ? 0xF4F6FC : 0x172138)
        secondary = Color(rgb: dark ? 0xB6C2D9 : 0x516078)
        edge = Color(rgb: dark ? 0x8492AC : 0x75829A)
        accent = Color(rgb: dark ? 0xA7B4FF : 0x3F50CF)
        violet = Color(rgb: dark ? 0xC7A8FF : 0x7040BB)
        success = Color(rgb: dark ? 0x5ADBAE : 0x087253)
        warning = Color(rgb: dark ? 0xFFCA78 : 0x8B5005)
        error = Color(rgb: dark ? 0xFF94A1 : 0xBC283E)
        disabled = Color(rgb: dark ? 0xA3AECA : 0x5B667C)
    }
}

extension Color {
    fileprivate init(rgb: Int) {
        self.init(
            .sRGB, red: Double((rgb >> 16) & 255) / 255, green: Double((rgb >> 8) & 255) / 255,
            blue: Double(rgb & 255) / 255)
    }
}

/// Named sizes scale the minimum dimensions without clipping Dynamic Type.
public enum CraftedSize: String, CaseIterable, Sendable {
    /// A 44-point minimum shell with smaller insets.
    case compact
    /// A 56-point minimum shell with standard insets.
    case regular
    /// A 64-point minimum shell with larger insets.
    case spacious
    var dimensions: (height: CGFloat, h: CGFloat, v: CGFloat, symbol: CGFloat, gap: CGFloat, radius: CGFloat) {
        switch self {
        case .compact: (44, 12, 8, 16, 8, 10)
        case .regular: (56, 16, 12, 20, 10, 14)
        case .spacious: (64, 20, 16, 22, 12, 18)
        }
    }
}

/// Optional dimensions in points. Omitted metrics retain the chosen style's geometry.
public struct CraftedMetrics: Sendable {
    /// Minimum height in points, subject to interaction target constraints.
    public var height: CGFloat?
    /// Horizontal content padding in points.
    public var horizontal: CGFloat?
    /// Vertical content padding in points.
    public var vertical: CGFloat?
    /// Gap between neighboring slots in points.
    public var spacing: CGFloat?
    /// Corner radius in points.
    public var radius: CGFloat?
    /// Base perimeter width in points.
    public var stroke: CGFloat?
    /// Override for the solid surface color.
    public var fill: Color?
    /// Optional shadow radius in points.
    public var shadow: CGFloat?
    /// Alignment of editable text.
    public var alignment: TextAlignment?
    /// Override only the provided dimensions.
    public init(
        height: CGFloat? = nil, horizontal: CGFloat? = nil, vertical: CGFloat? = nil, spacing: CGFloat? = nil,
        radius: CGFloat? = nil, stroke: CGFloat? = nil, fill: Color? = nil, shadow: CGFloat? = nil,
        alignment: TextAlignment? = nil
    ) {
        self.height = height
        self.horizontal = horizontal
        self.vertical = vertical
        self.spacing = spacing
        self.radius = radius
        self.stroke = stroke
        self.fill = fill
        self.shadow = shadow
        self.alignment = alignment
    }
    mutating func merge(_ next: Self) {
        height = next.height ?? height
        horizontal = next.horizontal ?? horizontal
        vertical = next.vertical ?? vertical
        spacing = next.spacing ?? spacing
        radius = next.radius ?? radius
        stroke = next.stroke ?? stroke
        fill = next.fill ?? fill
        shadow = next.shadow ?? shadow
        alignment = next.alignment ?? alignment
    }
}

/// A host-owned semantic theme. Customize either palette before applying it.
public struct CraftedTheme: Sendable {
    /// Semantic colors in light appearance.
    public var light = CraftedPalette()
    /// Semantic colors in dark appearance.
    public var dark = CraftedPalette(dark: true)
    /// Caption font that scales with the system by default.
    public var title: Font = .subheadline.weight(.medium)
    /// Value and prompt font.
    public var input: Font = .body
    /// Message and counter font.
    public var support: Font = .footnote
    /// SF Symbol replacements keyed by the default symbol name.
    public var symbols: [String: String] = [:]
    /// Localized replacements keyed by package string key.
    public var strings: [String: String] = [:]
    /// Overrides for individual dimensions and colors.
    public var metrics = CraftedMetrics()
    /// Custom transition policy, subject to system accessibility preferences.
    public var motion: CraftedMotion = .smooth
    /// Start with the system typography and adaptive palette.
    public init() {}
}
