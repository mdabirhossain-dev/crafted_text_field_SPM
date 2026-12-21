import AppKit
import CraftedTextField
import SwiftUI

// Off-screen native AppKit rendering at one common scale. No special library testing hooks.
@main struct Capture {
    static func main() async throws {
        let _ = NSApplication.shared
        let directory = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        for dark in [false, true] {
            let scheme: ColorScheme = dark ? .dark : .light
            let mode = dark ? "dark" : "light"
            for style in CraftedStyle.allCases {
                let name = style.rawValue
                let moving = [CraftedStyle.floating, .slideUp, .shrinkUp, .floatingEdge].contains(style)
                let states =
                    ["empty", "focused", "invalid"] + (moving ? ["focusedEmpty", "filledBlurred"] : [])
                for state in states {
                    let control = CraftedFieldControl()
                    let text =
                        ["empty", "focusedEmpty"].contains(state) ? "" : state == "invalid" ? "maya@" : "maya"
                    let field = CraftedTextField.email(text: .constant(text))
                        .craftedStyle(style)
                        .craftedControl(control)
                        .craftedHelper("Use your preferred email address.")
                        .craftedMotion(.none)
                        .frame(width: 358)
                        .padding(16)
                        .frame(width: 390, height: 164)
                        .background(CraftedPalette(dark: dark).canvas)
                        .environment(\.colorScheme, scheme)
                        .environment(\.locale, Locale(identifier: "en_US"))
                    let host = NSHostingView(rootView: field)
                    let window = NSWindow(
                        contentRect: NSRect(x: 0, y: 0, width: 390, height: 164), styleMask: [.titled],
                        backing: .buffered, defer: false)
                    window.isReleasedWhenClosed = false
                    window.contentView = host
                    window.appearance = NSAppearance(named: dark ? .darkAqua : .aqua)
                    host.layoutSubtreeIfNeeded()
                    window.makeFirstResponder(nil)
                    try await Task.sleep(for: .milliseconds(12))
                    if state == "invalid" {
                        let passed = await control.validate()
                        if passed { throw CocoaError(.validationMissingMandatoryProperty) }
                    }
                    if ["focused", "focusedEmpty"].contains(state) { control.focus() }
                    try await Task.sleep(for: .milliseconds(25))
                    host.layoutSubtreeIfNeeded()
                    guard let image = host.bitmapImageRepForCachingDisplay(in: host.bounds) else {
                        throw CocoaError(.fileWriteUnknown)
                    }
                    host.cacheDisplay(in: host.bounds, to: image)
                    guard let data = image.representation(using: .png, properties: [:]) else {
                        throw CocoaError(.fileWriteUnknown)
                    }
                    try data.write(to: directory.appendingPathComponent("\(mode)-\(name)-\(state).png"))
                    window.contentView = nil
                    window.close()
                }
            }
        }
    }
}
