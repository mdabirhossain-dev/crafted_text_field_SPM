import SwiftUI

/// Derived from focus and presence only. Changing one nonempty draft to another cannot replay a lift.
struct LabelLift {
    let placement: CraftedTitle
    let focused: Bool
    let hasText: Bool

    var raised: Bool {
        switch placement {
        case .floating, .floatingEdge: focused || hasText
        case .slideUp, .shrinkUp: hasText
        default: false
        }
    }

    var scale: CGFloat { raised && placement != .slideUp ? 0.82 : 1 }

    func text(title: String, prompt: String?) -> String {
        guard let prompt, !prompt.isEmpty else { return title }
        if title.isEmpty { return prompt }
        return !raised && placement != .floating && placement != .floatingEdge ? prompt : title
    }
}

/// Keeps the growing accent clear of the keyline and its rounded corners.
struct RailAccent: Shape {
    let radius: CGFloat
    let border: CGFloat
    let rtl: Bool
    var progress: CGFloat

    var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }

    func path(in bounds: CGRect) -> Path {
        let leading = max(0, border) + 2
        let width = min(4, bounds.width - 2 * leading)
        let corner = min(max(0, radius), min(bounds.height, bounds.width) / 2)
        let padding = max(8, leading + 2, corner * 0.65)
        let height = min(bounds.height * (0.45 + 0.27 * min(1, max(0, progress))), bounds.height - 2 * padding)
        guard width > 0, height > 0 else { return Path() }
        let x = rtl ? bounds.maxX - leading - width : bounds.minX + leading
        return Path(
            roundedRect: CGRect(x: x, y: bounds.midY - height / 2, width: width, height: height),
            cornerRadius: width / 2)
    }
}

/// One caption with two positions; the native editor remains mounted in both.
struct EdgeLabelPosition {
    let leading: CGFloat
    let centerY: CGFloat
    let width: CGFloat

    init(editor: CGRect, shell: CGSize, radius: CGFloat, raised: Bool, rtl: Bool) {
        let editorLeading = rtl ? shell.width - editor.maxX : editor.minX
        let corner = min(max(0, radius), min(shell.width, shell.height) / 2)
        leading = max(0, raised ? max(editorLeading - 5, corner + 2) : editorLeading - 5)
        centerY = raised ? 0 : editor.midY
        width = max(0, min(editor.width + 10, shell.width - leading - 8))
    }
}

/// Start at a known point on the actual contour. Trimming the path, instead of rotating
/// a rectangle, keeps the tangent and corner radius correct for wide and multiline fields.
struct FocusTrace: Shape {
    enum Route: CaseIterable { case circuit, split, bottom, quarters }

    let route: Route
    let radius: CGFloat
    let inset: CGFloat
    let rtl: Bool
    var progress: CGFloat

    var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }

    func path(in bounds: CGRect) -> Path {
        let fraction = min(max(0, progress), 1)
        guard fraction > 0, bounds.width > 2 * inset, bounds.height > 2 * inset else { return Path() }
        let rect = bounds.insetBy(dx: inset, dy: inset)
        let r = min(max(radius - inset, 0), min(rect.height, rect.width) / 2)
        let left = rtl ? rect.maxX : rect.minX
        let right = rtl ? rect.minX : rect.maxX
        let leading = CGPoint(x: left, y: rect.midY)
        let top = CGPoint(x: rect.midX, y: rect.minY)
        let trailing = CGPoint(x: right, y: rect.midY)
        let bottom = CGPoint(x: rect.midX, y: rect.maxY)

        var outline = Path()
        func turn(_ x: CGFloat, _ y: CGFloat, to end: CGPoint) {
            let corner = CGPoint(x: x, y: y)
            if r > 0 {
                outline.addArc(tangent1End: corner, tangent2End: end, radius: r)
            } else {
                outline.addLine(to: corner)
            }
            outline.addLine(to: end)
        }
        outline.move(to: route == .bottom ? bottom : leading)
        if route == .bottom { turn(left, rect.maxY, to: leading) }
        turn(left, rect.minY, to: top)
        turn(right, rect.minY, to: trailing)
        turn(right, rect.maxY, to: bottom)
        if route != .bottom { turn(left, rect.maxY, to: leading) }
        outline.closeSubpath()
        if fraction == 1 { return outline }

        switch route {
        case .circuit, .bottom:
            return outline.trimmedPath(from: 0, to: fraction)
        case .split:
            var strokes = outline.trimmedPath(from: 1 - fraction / 2, to: 1)
            strokes.addPath(outline.trimmedPath(from: 0, to: fraction / 2))
            return strokes
        case .quarters:
            var strokes = Path()
            for index in 0..<4 {
                let start = CGFloat(index) / 4
                strokes.addPath(outline.trimmedPath(from: start, to: start + fraction / 4))
            }
            return strokes
        }
    }
}

extension CraftedStyle {
    var traceRoute: FocusTrace.Route? { defaults.traceRoute }
}

/// Draw both halves in one shape so their endpoints meet on the same physical pixel.
struct FocusUnderline: Shape {
    enum Origin { case leading, center, split }
    let origin: Origin
    var rtl = false
    var progress: CGFloat

    var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }

    func path(in rect: CGRect) -> Path {
        guard progress > 0, !rect.isEmpty else { return Path() }
        if progress >= 1 { return Path(rect) }
        let span = rect.width * progress / 2
        var strokes = Path()
        if origin == .leading {
            let width = rect.width * progress
            return Path(
                CGRect(x: rtl ? rect.maxX - width : rect.minX, y: rect.minY, width: width, height: rect.height))
        }
        if origin == .split {
            strokes.addRect(CGRect(x: rect.minX, y: rect.minY, width: span, height: rect.height))
            strokes.addRect(CGRect(x: rect.maxX - span, y: rect.minY, width: span, height: rect.height))
        } else {
            strokes.addRect(rect.insetBy(dx: rect.width / 2 - span, dy: 0))
        }
        return strokes
    }
}

/// Only a settled, blocking validation issue warrants deliberate error displacement.
enum ShakePolicy {
    static func shouldTrigger(_ status: CraftedStatus) -> Bool {
        if case .issue(let issue) = status { return issue.severity == .error }
        return false
    }
}

/// Use the validated revision rather than a length-only or host-provided success message.
enum CodeWavePolicy {
    static func revision(
        enabled: Bool, visibleStatus: CraftedStatus, validatedStatus: CraftedStatus,
        count: Int, expected: Int, revision: UInt64
    ) -> UInt64? {
        enabled && visibleStatus == .valid && validatedStatus == .valid && count == expected ? revision : nil
    }
}
