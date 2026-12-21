import AppKit
import CraftedTextField
import SwiftUI

@main struct GalleryHostCheck {
    @MainActor static func main() async throws {
        _ = NSApplication.shared
        let window = NSWindow(
            contentRect: .init(x: 0, y: 0, width: 370, height: 440),
            styleMask: [.titled], backing: .buffered, defer: false)
        window.isReleasedWhenClosed = false
        defer { window.close() }
        let shells = StyleFamily.allCases.flatMap(\.variants)
        precondition(shells.count == CraftedStyle.allCases.count && Set(shells) == Set(CraftedStyle.allCases))
        precondition(InputCategory.allCases.count == 10)
        var count = 0

        func mount(
            _ category: InputCategory, _ style: CraftedStyle, _ variant: ComponentVariant?, _ kind: PreviewKind
        ) {
            let card = PreviewCard(
                category: category, preset: category.studioPresets.first ?? .email,
                style: style, variant: variant,
                length: category == .pin ? 4 : 6, example: kind, choose: { _, _, _, _ in })
            let host = NSHostingView(rootView: card.frame(width: 340))
            window.contentView = host
            host.layoutSubtreeIfNeeded()
            let size = host.fittingSize
            precondition(
                size.width.isFinite && size.height.isFinite && size.height > 0,
                "Invalid layout: \(category.rawValue) / \(style.rawValue)")
            count += 1
        }

        for category in InputCategory.allCases {
            for style in shells { mount(category, style, category.defaultVariant, .shell) }
            precondition(Set(category.variants.map(\.id)).count == category.variants.count)
            for variant in category.variants { mount(category, variant.shell, variant, .component) }
            print("Mounted \(category.title): \(category.detail)")
            // Let native representables complete their scheduled state and layout updates.
            try await Task.sleep(for: .milliseconds(30))
        }
        let expected =
            InputCategory.allCases.count * CraftedStyle.allCases.count
            + InputCategory.allCases.reduce(0) { $0 + $1.variants.count }
        precondition(count == expected)
        print("PASS: \(count) native Showcase cards mounted and measured.")
    }
}
