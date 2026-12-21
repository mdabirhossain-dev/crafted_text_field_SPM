import SwiftUI

/// Appearance of committed tokens, independently of the editable field shell.
public enum CraftedChipStyle: String, CaseIterable, Sendable {
    case capsule, rounded, outlined, tinted, minimal, square, tile, rail, gradient, dashed, brackets, badge
}

/// An editable list of ordinary tags. The host owns committed tokens; the draft is temporary.
/// Return or Add commits comma/newline-separated tokens. Commit is explicit to preserve IME composition.
public struct CraftedTokenInput: View {
    @Binding private var tokens: [String]
    @State private var draft = ""
    @State private var control = CraftedFieldControl()
    @Environment(\.crafted) private var config
    @Environment(\.isEnabled) private var enabled
    @Environment(\.colorScheme) private var scheme
    @Environment(\.locale) private var locale

    private let title: String
    private let prompt: String
    private let maximum: Int?
    private let chipStyle: CraftedChipStyle
    private let allowsDuplicates: Bool
    private let onChange: (@MainActor ([String]) -> Void)?

    /// Create a token editor with optional capacity and duplicate policy.
    public init(
        _ title: String, tokens: Binding<[String]>, prompt: String = "Add a tag",
        maximum: Int? = nil, chipStyle: CraftedChipStyle = .capsule, allowsDuplicates: Bool = false,
        onChange: (@MainActor ([String]) -> Void)? = nil
    ) {
        self.title = title
        _tokens = tokens
        self.prompt = prompt
        self.maximum = maximum.map { max(0, $0) }
        self.chipStyle = chipStyle
        self.allowsDuplicates = allowsDuplicates
        self.onChange = onChange
    }

    private var palette: CraftedPalette { scheme == .dark ? config.theme.dark : config.theme.light }
    private var editable: Bool { enabled && config.readOnly != true }
    private var atCapacity: Bool { maximum.map { tokens.count >= $0 } ?? false }
    private func word(_ key: String) -> String { CraftedText.package(key).resolve(locale) }

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if !tokens.isEmpty {
                ChipFlow {
                    ForEach(tokens.indices, id: \.self) { index in
                        chip(tokens[index], index: index)
                    }
                }
            }
            CraftedTextField(title, text: $draft, prompt: prompt)
                .craftedControl(control)
                .craftedClear(.never)
                .craftedUndo(false)
                .craftedRequired(false)
                .craftedRules([], replace: true)
                .environment(\.formScope, nil)
                .onSubmit { commit() }
                .craftedTrailing {
                    Button(action: commit) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                            .frame(minWidth: 44, minHeight: 44)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(word("token.add"))
                    .disabled(!editable || atCapacity || TokenPolicy.parts(draft).isEmpty)
                }
                .disabled(!editable || atCapacity)
            if let maximum {
                Text("\(tokens.count) / \(maximum)")
                    .font(config.theme.support)
                    .foregroundStyle(palette.secondary)
                    .accessibilityLabel("\(tokens.count) / \(maximum)")
            }
        }
        .privacySensitive(config.sensitive == true)
    }

    private func commit() {
        guard editable else { return }
        let result = TokenPolicy.commit(draft, to: tokens, maximum: maximum, allowsDuplicates: allowsDuplicates)
        draft = result.remainder
        guard result.tokens != tokens else { return }
        tokens = result.tokens
        onChange?(tokens)
    }

    private func chip(_ token: String, index: Int) -> some View {
        let radius: CGFloat =
            chipStyle == .capsule ? 999 : chipStyle == .square ? 0 : chipStyle == .rounded ? 10 : 7
        let fill: Color =
            switch chipStyle {
            case .capsule, .rounded, .tile, .rail, .badge, .square: palette.well
            case .tinted: palette.accent.opacity(0.13)
            case .outlined, .minimal, .gradient, .dashed, .brackets: .clear
            }
        return HStack(spacing: 4) {
            Text(verbatim: token)
                .lineLimit(2).font(config.theme.support)
                .padding(.leading, 10)
            if editable {
                Button {
                    guard tokens.indices.contains(index) else { return }
                    tokens.remove(at: index)
                    onChange?(tokens)
                } label: {
                    Image(systemName: "xmark")
                        .font(.caption.weight(.semibold))
                        .frame(minWidth: 44, minHeight: 44)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("\(word("token.remove")) \(token)")
            } else {
                Spacer().frame(width: 8)
            }
        }
        .foregroundStyle(editable ? palette.ink : palette.disabled)
        .frame(minHeight: 44)
        .background {
            if chipStyle == .gradient {
                RoundedRectangle(cornerRadius: radius)
                    .fill(
                        LinearGradient(
                            colors: [palette.well, palette.accent.opacity(0.2)], startPoint: .leading,
                            endPoint: .trailing))
            } else {
                RoundedRectangle(cornerRadius: radius).fill(fill)
            }
        }
        .overlay {
            if chipStyle == .rail {
                HStack {
                    Capsule().fill(palette.accent).frame(width: 3).padding(.vertical, 6)
                    Spacer(minLength: 0)
                }
                .allowsHitTesting(false)
            } else if chipStyle == .badge {
                VStack {
                    HStack {
                        Spacer()
                        Circle().fill(palette.accent).frame(width: 5, height: 5)
                    }
                    Spacer()
                }
                .padding(6).allowsHitTesting(false)
            } else if chipStyle == .dashed {
                RoundedRectangle(cornerRadius: radius).strokeBorder(
                    palette.edge, style: StrokeStyle(lineWidth: 1, dash: [5, 3])
                )
                .allowsHitTesting(false)
            } else if chipStyle == .tile {
                RoundedRectangle(cornerRadius: radius).strokeBorder(palette.accent.opacity(0.55), lineWidth: 2)
                    .padding(2)
                    .allowsHitTesting(false)
            } else if chipStyle == .brackets {
                HStack {
                    Text("[").font(.title2).foregroundStyle(palette.accent)
                    Spacer()
                    Text("]").font(.title2).foregroundStyle(palette.accent)
                }.allowsHitTesting(false).accessibilityHidden(true)
            } else if chipStyle == .outlined {
                RoundedRectangle(cornerRadius: radius).strokeBorder(palette.edge)
                    .allowsHitTesting(false)
            }
        }
    }
}

/// Pure commit rules: keep input order, compare ordinary tags case-insensitively, and retain overflow.
enum TokenPolicy {
    static func parts(_ draft: String) -> [String] {
        draft.components(separatedBy: CharacterSet(charactersIn: ",\n\r"))
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
    }

    static func commit(
        _ draft: String, to previous: [String], maximum: Int?, allowsDuplicates: Bool
    ) -> (tokens: [String], remainder: String) {
        var result = previous
        var excess: [String] = []
        for part in parts(draft) {
            if !allowsDuplicates && result.contains(where: { $0.caseInsensitiveCompare(part) == .orderedSame })
            {
                continue
            }
            if let maximum, result.count >= max(0, maximum) { excess.append(part) } else { result.append(part) }
        }
        return (result, excess.joined(separator: ", "))
    }
}

/// Positions chips using their measured size; no fixed column count or geometry feedback loop.
private struct ChipFlow: Layout {
    let spacing: CGFloat = 6

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        rows(width: proposal.width ?? .infinity, subviews: subviews).size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let layout = rows(width: bounds.width, subviews: subviews)
        for (view, frame) in zip(subviews, layout.frames) {
            view.place(
                at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY),
                anchor: .topLeading, proposal: ProposedViewSize(frame.size))
        }
    }

    private func rows(width: CGFloat, subviews: Subviews) -> (size: CGSize, frames: [CGRect]) {
        let maxWidth = max(1, width)
        var x: CGFloat = 0
        var y: CGFloat = 0
        var height: CGFloat = 0
        var used: CGFloat = 0
        var frames: [CGRect] = []
        for view in subviews {
            let ideal = view.sizeThatFits(.unspecified)
            let size = view.sizeThatFits(ProposedViewSize(width: min(ideal.width, maxWidth), height: nil))
            if x > 0 && x + size.width > maxWidth {
                y += height + spacing
                x = 0
                height = 0
            }
            frames.append(CGRect(origin: CGPoint(x: x, y: y), size: size))
            used = max(used, x + size.width)
            height = max(height, size.height)
            x += size.width + spacing
        }
        return (CGSize(width: used, height: y + height), frames)
    }
}
