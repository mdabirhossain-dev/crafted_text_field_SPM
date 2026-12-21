import SwiftUI

#if os(macOS)
    import AppKit
#elseif os(iOS) || os(visionOS)
    import UIKit
#endif

/// A native attributed document editor. The binding retains fonts, underline, strikethrough and other
/// attributed-string runs. Formatting applies to the native selection, or to subsequently typed text.
/// iOS, iPadOS, Mac Catalyst, macOS and visionOS provide editing. TV and Watch display the document
/// without destructive plain-text conversion.
public struct CraftedRichTextEditor: View {
    @Binding private var text: NSAttributedString
    @State private var focused = false
    @State private var width: CGFloat = 320
    @State private var session = RichEditorSession()
    @Environment(\.crafted) private var config
    @Environment(\.isEnabled) private var enabled
    @Environment(\.colorScheme) private var scheme
    @Environment(\.colorSchemeContrast) private var contrast
    @Environment(\.layoutDirection) private var direction
    @Environment(\.accessibilityReduceMotion) private var reduced
    @Environment(\.accessibilityReduceTransparency) private var opaque
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.locale) private var locale

    private let title: String
    private let prompt: String
    private let height: CGFloat

    public init(
        _ title: String, text: Binding<NSAttributedString>, prompt: String = "Write here",
        height: CGFloat = 150
    ) {
        self.title = title
        _text = text
        self.prompt = prompt
        self.height = max(80, height.isFinite ? height : 150)
    }

    private var presentation: CraftedRichTextStyle { config.richTextStyle ?? .automatic }
    private var palette: CraftedPalette { scheme == .dark ? config.theme.dark : config.theme.light }
    private var editable: Bool {
        #if os(tvOS) || os(watchOS)
            false
        #else
            enabled && config.readOnly != true
        #endif
    }
    private var motion: CraftedMotion { reduced || !editable ? .none : config.motion ?? config.theme.motion }
    private var appearance: ResolvedAppearance {
        var metrics = config.theme.metrics
        metrics.merge(config.metrics)
        let size = config.size ?? .regular
        return .init(
            style: config.style ?? .adaptive, metrics: metrics, size: size, title: config.title,
            custom: config.custom != nil, narrow: typeSize.isAccessibilitySize || width < 260,
            code: false, affix: false, iconAllowed: config.icons != false, width: width,
            longTitle: CGFloat(title.count) * 9 > max(0, width - 120))
    }

    public var body: some View {
        let appearance = appearance
        let options = CraftedStyleConfiguration(
            phase: !enabled ? .disabled : !editable ? .readOnly : .neutral,
            focused: editable && focused, size: appearance.size, direction: direction,
            reducedMotion: motion == .none, reducedTransparency: opaque,
            increasedContrast: contrast == .increased,
            largeText: typeSize.isAccessibilitySize,
            slots: appearance.icon ? [.editor, .leading] : [.editor],
            tint: !editable ? palette.disabled : appearance.defaults.ink ? palette.ink : palette.accent,
            palette: palette)
        let chrome = Chrome(appearance: appearance, options: options, motion: motion)
        return VStack(alignment: .leading, spacing: 6) {
            if appearance.placement == .above { caption }
            #if !os(tvOS) && !os(watchOS)
                if editable && presentation == .banner { toolbar }
            #endif
            if let custom = config.custom {
                custom.render(customContext(chrome))
            } else {
                shell(chrome)
            }
            #if os(tvOS) || os(watchOS)
                Text(verbatim: word("rich.unsupported"))
                    .font(config.theme.support).foregroundStyle(palette.secondary)
            #else
                if editable && presentation != .banner { toolbar }
            #endif
        }
        .onGeometryChange(for: CGFloat.self) {
            $0.size.width
        } action: {
            width = $0
        }
        .privacySensitive(config.sensitive == true)
    }

    private func word(_ key: String) -> String { CraftedText.package(key).resolve(locale) }
    private var caption: some View {
        Text(verbatim: title).font(config.theme.title).foregroundStyle(palette.ink)
            .accessibilityHidden(true)
    }
    private func customContext(_ chrome: Chrome) -> CraftedStyleConfiguration {
        var result = chrome.options
        result.content = AnyView(row(chrome))
        return result
    }
    private func shell(_ chrome: Chrome) -> some View {
        let appearance = chrome.appearance
        let lift = LabelLift(placement: appearance.placement, focused: focused, hasText: text.length > 0)
        let edge = appearance.edgeMovingTitle
        return VStack(alignment: .leading, spacing: 0) {
            if appearance.caption == .banner {
                caption.frame(maxWidth: .infinity, alignment: .leading)
                    .padding(8).background(palette.well, in: RoundedRectangle(cornerRadius: 8))
            }
            row(chrome)
        }
        .background { chrome }
        .overlay(alignment: .topLeading) {
            if appearance.caption == .notched || appearance.caption == .badge {
                caption.padding(.horizontal, 6).padding(.vertical, 2)
                    .background(chrome.captionBackdrop, in: RoundedRectangle(cornerRadius: 4))
                    .offset(x: 14, y: -12).allowsHitTesting(false)
            } else if edge {
                caption
                    .lineLimit(1)
                    .padding(.horizontal, 5).padding(.vertical, 2)
                    .background {
                        RoundedRectangle(cornerRadius: 4).fill(chrome.captionBackdrop)
                            .opacity(lift.raised ? 1 : 0)
                    }
                    .scaleEffect(lift.scale, anchor: .leading)
                    .padding(.leading, appearance.icon ? appearance.inset + 30 : appearance.inset)
                    .offset(y: lift.raised ? -11 : 12)
                    .animation(motion.animation(reduced: reduced, duration: 0.2), value: lift.raised)
                    .allowsHitTesting(false)
            }
        }
        .padding(.top, edge || appearance.caption == .notched || appearance.caption == .badge ? 12 : 0)
    }

    private func row(_ chrome: Chrome) -> some View {
        let appearance = chrome.appearance
        let lift = LabelLift(placement: appearance.placement, focused: focused, hasText: text.length > 0)
        let moving = appearance.movingTitle && !appearance.edgeMovingTitle
        return HStack(alignment: .top, spacing: appearance.metrics.spacing ?? 8) {
            if appearance.placement == .inline {
                caption.frame(maxWidth: width * 0.28, alignment: .leading)
            } else if appearance.icon {
                chrome.symbol("text.alignleft")
                    .padding(.top, 4)
            }
            VStack(alignment: .leading, spacing: 2) {
                if appearance.caption == .stacked { caption }
                editor
                    .padding(.top, moving ? 22 : 0)
                    .overlay(alignment: .topLeading) {
                        if moving {
                            caption
                                .scaleEffect(lift.scale, anchor: .leading)
                                .offset(y: lift.raised ? 0 : 22)
                                .animation(
                                    motion.animation(reduced: reduced, duration: 0.2), value: lift.raised
                                )
                                .allowsHitTesting(false)
                        }
                    }
                    .overlay(alignment: .topLeading) {
                        if text.length == 0 && (!appearance.movingTitle || lift.raised) {
                            Text(verbatim: prompt).font(config.theme.input)
                                .foregroundStyle(palette.secondary)
                                .padding(.top, moving ? 23 : 2)
                                .allowsHitTesting(false).accessibilityHidden(true)
                        }
                    }
            }
            .layoutPriority(1)
        }
        .padding(.leading, appearance.defaults.divided && appearance.icon ? 0 : appearance.inset)
        .padding(.trailing, appearance.inset)
        .padding(.vertical, max(10, appearance.metrics.vertical ?? 12))
    }

    @ViewBuilder private var editor: some View {
        #if os(tvOS) || os(watchOS)
            Text(verbatim: text.string)
                .font(config.theme.input)
                .foregroundStyle(palette.ink)
                .frame(maxWidth: .infinity, minHeight: height, alignment: .topLeading)
                .accessibilityLabel(title)
        #else
            NativeRichEditor(
                text: $text, focused: $focused, session: session, editable: editable,
                title: title, palette: palette, sensitive: config.sensitive == true
            )
            .frame(height: height)
        #endif
    }

    #if !os(tvOS) && !os(watchOS)
        @ViewBuilder private var toolbar: some View {
            if presentation == .stacked {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 4) {
                    ForEach(RichTextCommand.allCases, id: \.self) { tool($0, expanded: true) }
                }
            } else {
                HStack(spacing: presentation == .split ? 0 : 4) {
                    ForEach(RichTextCommand.allCases, id: \.self) { command in
                        tool(command, expanded: presentation == .banner)
                        if presentation == .split && command == .italic { Divider().frame(height: 32) }
                    }
                    if presentation != .banner { Spacer(minLength: 0) }
                }
                .padding(
                    presentation == .capsule || presentation == .banner || presentation == .outline ? 3 : 0
                )
                .background {
                    if presentation == .capsule { Capsule().fill(palette.well) }
                    if presentation == .banner { RoundedRectangle(cornerRadius: 8).fill(palette.well) }
                }
                .overlay {
                    if presentation == .outline {
                        RoundedRectangle(cornerRadius: 8).strokeBorder(palette.edge).allowsHitTesting(false)
                    }
                }
            }
        }

        private func tool(_ command: RichTextCommand, expanded: Bool) -> some View {
            Button {
                session.format?(command)
            } label: {
                Group {
                    if presentation == .minimal {
                        Text(
                            ["bold": "B", "italic": "I", "underline": "U", "strike": "S"][command.rawValue]
                                ?? ""
                        )
                        .font(.body.weight(.semibold))
                        .italic(command == .italic)
                        .underline(command == .underline)
                        .strikethrough(command == .strike)
                    } else {
                        Image(systemName: command.symbol).font(.body.weight(.medium))
                    }
                }
                .frame(minWidth: 44, minHeight: 44)
                .frame(maxWidth: expanded ? .infinity : nil)
                .background {
                    if presentation == .tile || presentation == .stacked {
                        RoundedRectangle(cornerRadius: 8).fill(palette.well)
                    }
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .foregroundStyle(palette.accent)
            .accessibilityLabel(word("rich." + command.rawValue))
            .accessibilityIdentifier("rich-" + command.rawValue)
        }
    #endif
}

@MainActor private final class RichEditorSession {
    var format: ((RichTextCommand) -> Void)?
}

enum RichTextCommand: String, CaseIterable {
    case bold, italic, underline, strike
    var symbol: String {
        switch self {
        case .bold: "bold"
        case .italic: "italic"
        case .underline: "underline"
        case .strike: "strikethrough"
        }
    }
}

#if os(macOS) || os(iOS) || os(visionOS)
    #if os(macOS)
        typealias RichFont = NSFont
    #else
        typealias RichFont = UIFont
    #endif

    enum RichTextFormatting {
        static func range(_ range: NSRange, length: Int) -> NSRange {
            let start = min(max(0, range.location), length)
            return NSRange(location: start, length: min(max(0, range.length), length - start))
        }

        @MainActor static func has(_ command: RichTextCommand, attributes: [NSAttributedString.Key: Any])
            -> Bool
        {
            switch command {
            case .underline: return (attributes[.underlineStyle] as? Int ?? 0) != 0
            case .strike: return (attributes[.strikethroughStyle] as? Int ?? 0) != 0
            case .bold, .italic:
                guard let font = attributes[.font] as? RichFont else { return false }
                #if os(macOS)
                    return NSFontManager.shared.traits(of: font).contains(
                        command == .bold ? .boldFontMask : .italicFontMask)
                #else
                    return font.fontDescriptor.symbolicTraits.contains(
                        command == .bold ? .traitBold : .traitItalic)
                #endif
            }
        }

        @MainActor static func changed(
            _ command: RichTextCommand, attributes: [NSAttributedString.Key: Any], enabled: Bool,
            base: RichFont
        ) -> [NSAttributedString.Key: Any] {
            var result = attributes
            switch command {
            case .underline, .strike:
                let key: NSAttributedString.Key = command == .underline ? .underlineStyle : .strikethroughStyle
                if enabled {
                    result[key] = NSUnderlineStyle.single.rawValue
                } else {
                    result.removeValue(forKey: key)
                }
            case .bold, .italic:
                let font = attributes[.font] as? RichFont ?? base
                #if os(macOS)
                    let trait: NSFontTraitMask = command == .bold ? .boldFontMask : .italicFontMask
                    result[.font] =
                        enabled
                        ? NSFontManager.shared.convert(font, toHaveTrait: trait)
                        : NSFontManager.shared.convert(font, toNotHaveTrait: trait)
                #else
                    let trait: UIFontDescriptor.SymbolicTraits = command == .bold ? .traitBold : .traitItalic
                    var traits = font.fontDescriptor.symbolicTraits
                    if enabled { traits.insert(trait) } else { traits.remove(trait) }
                    if let descriptor = font.fontDescriptor.withSymbolicTraits(traits) {
                        result[.font] = RichFont(descriptor: descriptor, size: font.pointSize)
                    }
                #endif
            }
            return result
        }

        @MainActor static func apply(
            _ command: RichTextCommand, to source: NSAttributedString, range requested: NSRange, base: RichFont
        ) -> NSAttributedString {
            let range = range(requested, length: source.length)
            guard range.length > 0 else { return source }
            let enabled = !has(command, attributes: source.attributes(at: range.location, effectiveRange: nil))
            let result = NSMutableAttributedString(attributedString: source)
            source.enumerateAttributes(in: range) { attributes, run, _ in
                result.setAttributes(
                    changed(command, attributes: attributes, enabled: enabled, base: base), range: run)
            }
            return NSAttributedString(attributedString: result)
        }
    }
#endif

#if os(iOS) || os(visionOS)
    private final class RichEditorTextView: UITextView {
        var suppressUndo = false
        override var undoManager: UndoManager? { suppressUndo ? nil : super.undoManager }
    }

    private struct NativeRichEditor: UIViewRepresentable {
        @Binding var text: NSAttributedString
        @Binding var focused: Bool
        let session: RichEditorSession
        let editable: Bool
        let title: String
        let palette: CraftedPalette
        let sensitive: Bool

        func makeCoordinator() -> Coordinator { Coordinator(parent: self) }
        func makeUIView(context: Context) -> UITextView {
            let view = RichEditorTextView()
            view.suppressUndo = sensitive
            view.backgroundColor = .clear
            view.textContainerInset = .zero
            view.textContainer.lineFragmentPadding = 0
            view.font = .preferredFont(forTextStyle: .body)
            view.adjustsFontForContentSizeCategory = true
            view.textColor = UIColor(palette.ink)
            view.delegate = context.coordinator
            context.coordinator.view = view
            return view
        }
        func updateUIView(_ view: UITextView, context: Context) {
            if let richView = view as? RichEditorTextView, richView.suppressUndo != sensitive {
                if sensitive {
                    richView.undoManager?.removeAllActions(withTarget: context.coordinator)
                    richView.undoManager?.removeAllActions(withTarget: richView)
                }
                richView.suppressUndo = sensitive
            }
            let coordinator = context.coordinator
            coordinator.parent = self
            view.isEditable = editable
            view.isSelectable = !sensitive || editable
            view.accessibilityLabel = title
            view.tintColor = UIColor(palette.accent)
            coordinator.update(text)
            session.format = { [weak coordinator] command in coordinator?.format(command) }
            if !editable && view.isFirstResponder { view.resignFirstResponder() }
        }

        @MainActor final class Coordinator: NSObject, UITextViewDelegate {
            var parent: NativeRichEditor
            weak var view: UITextView?
            var last: NSAttributedString?
            var updating = false
            init(parent: NativeRichEditor) { self.parent = parent }
            func update(_ value: NSAttributedString) {
                guard let view, view.markedTextRange == nil, last?.isEqual(to: value) != true else { return }
                let selection = view.selectedRange
                updating = true
                defer { updating = false }
                view.attributedText = value
                view.selectedRange = RichTextFormatting.range(selection, length: value.length)
                last = NSAttributedString(attributedString: value)
            }
            func textViewDidBeginEditing(_ textView: UITextView) { parent.focused = true }
            func textViewDidEndEditing(_ textView: UITextView) {
                parent.focused = false
                publish(textView)
            }
            func textViewDidChange(_ textView: UITextView) { publish(textView) }
            func textViewDidChangeSelection(_ textView: UITextView) {
                if textView.markedTextRange == nil && textView.isFirstResponder { publish(textView) }
            }
            func publish(_ view: UITextView) {
                guard !updating, view.markedTextRange == nil, let value = view.attributedText,
                    last?.isEqual(to: value) != true
                else { return }
                last = NSAttributedString(attributedString: value)
                if !parent.text.isEqual(to: value) { parent.text = NSAttributedString(attributedString: value) }
            }
            func format(_ command: RichTextCommand) {
                guard let view, parent.editable, view.markedTextRange == nil else { return }
                if !view.isFirstResponder { view.becomeFirstResponder() }
                let range = RichTextFormatting.range(view.selectedRange, length: view.attributedText.length)
                let font = UIFont.preferredFont(forTextStyle: .body)
                if range.length == 0 {
                    let attributes = view.typingAttributes
                    view.typingAttributes = RichTextFormatting.changed(
                        command, attributes: attributes,
                        enabled: !RichTextFormatting.has(command, attributes: attributes),
                        base: font)
                } else {
                    let old = NSAttributedString(attributedString: view.attributedText)
                    let formatted = RichTextFormatting.apply(command, to: old, range: range, base: font)
                    replace(formatted, selection: range, previous: old)
                }
            }
            func replace(_ value: NSAttributedString, selection: NSRange, previous: NSAttributedString) {
                guard let view else { return }
                view.undoManager?.registerUndo(withTarget: self) { target in
                    MainActor.assumeIsolated { target.replace(previous, selection: selection, previous: value) }
                }
                view.textStorage.setAttributedString(value)
                view.selectedRange = RichTextFormatting.range(selection, length: value.length)
                publish(view)
            }
        }
    }
#elseif os(macOS)
    private struct NativeRichEditor: NSViewRepresentable {
        @Binding var text: NSAttributedString
        @Binding var focused: Bool
        let session: RichEditorSession
        let editable: Bool
        let title: String
        let palette: CraftedPalette
        let sensitive: Bool

        func makeCoordinator() -> Coordinator { Coordinator(parent: self) }
        func makeNSView(context: Context) -> NSScrollView {
            let scroll = NSTextView.scrollableTextView()
            guard let view = scroll.documentView as? NSTextView else { return scroll }
            scroll.drawsBackground = false
            view.drawsBackground = false
            view.isRichText = true
            view.allowsUndo = !sensitive
            view.font = .preferredFont(forTextStyle: .body)
            view.textColor = NSColor(palette.ink)
            view.textContainerInset = .zero
            view.textContainer?.lineFragmentPadding = 0
            view.delegate = context.coordinator
            context.coordinator.view = view
            return scroll
        }
        func updateNSView(_ scroll: NSScrollView, context: Context) {
            let coordinator = context.coordinator
            coordinator.parent = self
            guard let view = coordinator.view else { return }
            if sensitive && view.allowsUndo { view.undoManager?.removeAllActions(withTarget: view) }
            view.allowsUndo = !sensitive
            view.isEditable = editable
            view.isSelectable = !sensitive || editable
            view.setAccessibilityLabel(title)
            view.insertionPointColor = NSColor(palette.accent)
            coordinator.update(text)
            session.format = { [weak coordinator] command in coordinator?.format(command) }
        }

        @MainActor final class Coordinator: NSObject, NSTextViewDelegate {
            var parent: NativeRichEditor
            weak var view: NSTextView?
            var last: NSAttributedString?
            var updating = false
            init(parent: NativeRichEditor) { self.parent = parent }
            func update(_ value: NSAttributedString) {
                guard let view, !view.hasMarkedText(), last?.isEqual(to: value) != true else { return }
                let selection = view.selectedRange()
                updating = true
                defer { updating = false }
                view.textStorage?.setAttributedString(value)
                view.setSelectedRange(RichTextFormatting.range(selection, length: value.length))
                last = NSAttributedString(attributedString: value)
            }
            func textDidBeginEditing(_ notification: Notification) { parent.focused = true }
            func textDidEndEditing(_ notification: Notification) {
                parent.focused = false
                publish()
            }
            func textDidChange(_ notification: Notification) { publish() }
            func textViewDidChangeSelection(_ notification: Notification) {
                if view?.window?.firstResponder === view { publish() }
            }
            func publish() {
                guard !updating, let view, !view.hasMarkedText() else { return }
                let value = view.attributedString()
                guard last?.isEqual(to: value) != true else { return }
                last = NSAttributedString(attributedString: value)
                if !parent.text.isEqual(to: value) { parent.text = NSAttributedString(attributedString: value) }
            }
            func format(_ command: RichTextCommand) {
                guard let view, parent.editable, !view.hasMarkedText() else { return }
                view.window?.makeFirstResponder(view)
                let range = RichTextFormatting.range(
                    view.selectedRange(), length: view.attributedString().length)
                let font = NSFont.preferredFont(forTextStyle: .body)
                if range.length == 0 {
                    let attributes = view.typingAttributes
                    view.typingAttributes = RichTextFormatting.changed(
                        command, attributes: attributes,
                        enabled: !RichTextFormatting.has(command, attributes: attributes),
                        base: font)
                } else if view.shouldChangeText(in: range, replacementString: nil) {
                    let value = RichTextFormatting.apply(
                        command, to: view.attributedString(), range: range, base: font)
                    view.textStorage?.setAttributedString(value)
                    view.setSelectedRange(range)
                    view.didChangeText()
                    publish()
                }
            }
        }
    }
#endif
