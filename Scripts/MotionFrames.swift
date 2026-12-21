import AppKit
import SwiftUI

@testable import CraftedTextField

/// Deterministic progress samples from the exact shapes used by Chrome, in physical coordinates.
@main struct MotionFrames {
    @MainActor static func main() throws {
        let progress: [CGFloat] = [0, 0.25, 0.5, 0.75, 1]
        let labels = [
            "Leading", "Center", "Split underline", "Trace", "Split trace", "Gradient trace", "Corner trace",
        ]
        for rtl in [false, true] {
            let image = NSImage(size: NSSize(width: 1100, height: 7 * 100 + 48))
            image.lockFocus()
            let context = NSGraphicsContext.current!.cgContext
            NSColor.white.setFill()
            NSRect(origin: .zero, size: image.size).fill()
            let foreground = NSColor(calibratedRed: 0.25, green: 0.31, blue: 0.81, alpha: 1)
            for (index, amount) in progress.enumerated() {
                "\(Int(amount * 100))%".draw(
                    at: CGPoint(x: 170 + index * 182, y: Int(image.size.height) - 30),
                    withAttributes: [.font: NSFont.systemFont(ofSize: 16, weight: .semibold)])
            }
            for (row, name) in labels.enumerated() {
                let y = image.size.height - 48 - CGFloat(row + 1) * 100
                name.draw(at: CGPoint(x: 10, y: y + 36), withAttributes: [.font: NSFont.systemFont(ofSize: 14)])
                for (column, amount) in progress.enumerated() {
                    let rect = CGRect(x: 0, y: 0, width: 158, height: 56)
                    context.saveGState()
                    context.translateBy(x: CGFloat(166 + column * 182), y: y + 72)
                    context.scaleBy(x: 1, y: -1)
                    context.setStrokeColor(NSColor.systemGray.cgColor)
                    context.setFillColor(foreground.cgColor)
                    context.setLineWidth(1)
                    if row < 3 {
                        let rule = CGRect(x: 0, y: 53, width: rect.width, height: 3)
                        context.stroke(CGRect(x: 0, y: rule.midY, width: rect.width, height: 0))
                        let origin: FocusUnderline.Origin = [.leading, .center, .split][row]
                        context.addPath(
                            FocusUnderline(origin: origin, rtl: rtl, progress: amount).path(in: rule).cgPath)
                        context.fillPath()
                    } else {
                        let route = FocusTrace.Route.allCases[row - 3]
                        let radius: CGFloat = [14, 20, 24, 8][row - 3]
                        context.addPath(
                            FocusTrace(route: route, radius: radius, inset: 1.5, rtl: rtl, progress: 1).path(
                                in: rect
                            ).cgPath)
                        context.strokePath()
                        context.setStrokeColor(foreground.cgColor)
                        context.setLineWidth(3)
                        context.setLineCap(.round)
                        context.setLineJoin(.round)
                        context.addPath(
                            FocusTrace(route: route, radius: radius, inset: 1.5, rtl: rtl, progress: amount)
                                .path(in: rect).cgPath)
                        context.strokePath()
                    }
                    context.restoreGState()
                }
            }
            image.unlockFocus()
            guard let tiff = image.tiffRepresentation, let rep = NSBitmapImageRep(data: tiff),
                let data = rep.representation(using: .png, properties: [:])
            else { throw CocoaError(.fileWriteUnknown) }
            let path = "Documentation/Motion-\(rtl ? "RTL" : "LTR").png"
            try data.write(to: URL(fileURLWithPath: path))
            print(path)
        }
    }
}
