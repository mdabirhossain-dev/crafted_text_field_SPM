import AppKit
import CraftedTextField

@main struct Compare {
    @MainActor static func main() throws {
        let base = URL(fileURLWithPath: "Documentation/Snapshots")
        let names = CraftedStyle.allCases.map(\.rawValue)
        var unique = Set<Data>()
        for page in 0..<((names.count + 9) / 10) {
            let rows = names.dropFirst(page * 10).prefix(10)
            let canvas = NSImage(size: NSSize(width: 6 * 390, height: rows.count * 196 + 40))
            canvas.lockFocus()
            NSColor(white: 0.93, alpha: 1).setFill()
            NSRect(origin: .zero, size: canvas.size).fill()
            for (row, name) in rows.enumerated() {
                let y = canvas.size.height - 40 - CGFloat(row + 1) * 196
                draw(name, x: 18, y: y + 171)
                for (column, state) in [
                    "light-empty", "light-focused", "light-invalid", "dark-empty", "dark-focused",
                    "dark-invalid",
                ].enumerated() {
                    let x = CGFloat(column * 390)
                    if row == 0 { draw(state, x: x + 18, y: canvas.size.height - 32) }
                    let path = base.appendingPathComponent(
                        state.replacingOccurrences(of: "-", with: "-\(name)-") + ".png")
                    let data = try Data(contentsOf: path)
                    guard let image = NSImage(data: data) else { throw CocoaError(.fileReadCorruptFile) }
                    if !unique.insert(data).inserted { print("Identical image: \(path.lastPathComponent)") }
                    image.draw(in: NSRect(x: x, y: y, width: 390, height: 164))
                }
            }
            canvas.unlockFocus()
            guard let tiff = canvas.tiffRepresentation, let rep = NSBitmapImageRep(data: tiff),
                let png = rep.representation(using: .png, properties: [:])
            else { throw CocoaError(.fileWriteUnknown) }
            try png.write(to: base.deletingLastPathComponent().appendingPathComponent("Compare-\(page+1).png"))
        }
        print("\(unique.count) pixel files with distinct encodings.")
    }
    static func draw(_ string: String, x: CGFloat, y: CGFloat) {
        (string as NSString).draw(
            at: NSPoint(x: x, y: y),
            withAttributes: [.font: NSFont.boldSystemFont(ofSize: 17), .foregroundColor: NSColor.black])
    }
}
