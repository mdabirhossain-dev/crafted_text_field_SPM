import SwiftUI
import XCTest

@testable import CraftedTextField

final class MotionTests: XCTestCase {
    func testLabelFollowsContentAcrossFocusClearAndUndo() {
        let sequence: [(focus: Bool, text: Bool)] = [
            (false, false), (true, false), (true, true), (false, true),
            (true, true), (true, false), (true, true), (false, false),
        ]
        for title in [CraftedTitle.slideUp, .shrinkUp, .floating, .floatingEdge] {
            for event in sequence {
                let lift = LabelLift(placement: title, focused: event.focus, hasText: event.text)
                let focusLift = title == .floating || title == .floatingEdge
                let raised = event.text || (focusLift && event.focus)
                XCTAssertEqual(lift.raised, raised)
                XCTAssertEqual(lift.scale, raised && title != .slideUp ? 0.82 : 1)
                XCTAssertEqual(
                    lift.text(title: "City", prompt: "Dhaka"),
                    focusLift || raised ? "City" : "Dhaka")
                XCTAssertEqual(lift.text(title: "City", prompt: nil), "City")
                XCTAssertEqual(lift.text(title: "", prompt: "Dhaka"), "Dhaka")
            }
        }
    }

    func testRailNeverTouchesVerticalBorder() {
        for height: CGFloat in [44, 56, 80] {
            let bounds = CGRect(x: 10, y: 20, width: 358, height: height)
            for radius: CGFloat in [0, 10, 999] {
                for border: CGFloat in [1, 2, 6] {
                    for rtl in [false, true] {
                        let resting = RailAccent(radius: radius, border: border, rtl: rtl, progress: 0)
                            .path(in: bounds).boundingRect
                        var previous = resting.height
                        for progress: CGFloat in [0, 0.25, 0.5, 0.75, 1, 1.25] {
                            let rail = RailAccent(radius: radius, border: border, rtl: rtl, progress: progress)
                                .path(in: bounds).boundingRect
                            XCTAssertGreaterThanOrEqual(rail.height + 0.001, previous)
                            XCTAssertLessThanOrEqual(rail.height, height * 0.72 + 0.001)
                            XCTAssertEqual(rail.midY, bounds.midY, accuracy: 0.001)
                            XCTAssertGreaterThanOrEqual(rail.minY, bounds.minY + 8)
                            XCTAssertLessThanOrEqual(rail.maxY, bounds.maxY - 8)
                            XCTAssertEqual(
                                rtl ? bounds.maxX - rail.maxX : rail.minX - bounds.minX,
                                border + 2, accuracy: 0.001)
                            previous = rail.height
                        }
                    }
                }
            }
        }
    }

    func testFloatingEdgeCaptionPositionAndFallbacks() {
        let shell = CGSize(width: 358, height: 56)
        for rtl in [false, true] {
            let editor = CGRect(x: rtl ? 62 : 50, y: 14, width: 246, height: 28)
            let idle = EdgeLabelPosition(editor: editor, shell: shell, radius: 12, raised: false, rtl: rtl)
            let raised = EdgeLabelPosition(editor: editor, shell: shell, radius: 12, raised: true, rtl: rtl)
            XCTAssertEqual(idle.centerY, editor.midY)
            XCTAssertEqual(raised.centerY, 0)
            XCTAssertEqual(idle.leading, 45)
            XCTAssertEqual(raised.leading, 45)
            XCTAssertEqual(raised.width, idle.width)
        }
        func appearance(_ style: CraftedStyle, narrow: Bool = false, code: Bool = false) -> ResolvedAppearance {
            .init(
                style: style, metrics: .init(), size: .regular, title: .floatingEdge,
                custom: false, narrow: narrow, code: code, affix: false, iconAllowed: true, width: 358)
        }
        XCTAssertTrue(appearance(.floatingEdge).edgeMovingTitle)
        XCTAssertTrue(appearance(.outline).edgeMovingTitle)
        XCTAssertTrue(appearance(.trace).edgeMovingTitle)
        XCTAssertEqual(appearance(.underline).placement, .floating)
        XCTAssertEqual(appearance(.floatingEdge, narrow: true).placement, .above)
        XCTAssertEqual(appearance(.floatingEdge, code: true).placement, .above)
    }

    func testUnderlineDirectionsAndFullCoverage() {
        let bounds = CGRect(x: 10, y: 4, width: 200, height: 3)
        for inward in [true, false] {
            func rule(_ amount: CGFloat) -> Path {
                FocusUnderline(origin: inward ? .split : .center, progress: amount).path(in: bounds)
            }
            XCTAssertTrue(rule(0).isEmpty)
            XCTAssertEqual(rule(0.5).contains(CGPoint(x: 35, y: 5)), inward)
            XCTAssertEqual(rule(0.5).contains(CGPoint(x: 185, y: 5)), inward)
            XCTAssertEqual(rule(0.5).contains(CGPoint(x: 110, y: 5)), !inward)
            XCTAssertEqual(rule(1).boundingRect, bounds)
            XCTAssertEqual(rule(1.1).boundingRect, bounds)
        }
    }

    func testTracesCloseWithoutGapsAtCustomRadii() {
        let bounds = CGRect(x: 0, y: 0, width: 358, height: 66)
        for route in FocusTrace.Route.allCases {
            for radius: CGFloat in [0, 14, 999] {
                for rtl in [true, false] {
                    var stroke = FocusTrace(route: route, radius: radius, inset: 1.5, rtl: rtl, progress: 0)
                    XCTAssertTrue(stroke.path(in: bounds).isEmpty)
                    stroke.animatableData = 1
                    let path = stroke.path(in: bounds)
                    XCTAssertTrue(stroke.path(in: .zero).isEmpty)
                    XCTAssertEqual(path.boundingRect, bounds.insetBy(dx: 1.5, dy: 1.5))
                    XCTAssertTrue(path.contains(CGPoint(x: bounds.midX, y: bounds.midY)))
                    var closed = 0
                    path.cgPath.applyWithBlock { element in
                        if element.pointee.type == .closeSubpath { closed += 1 }
                    }
                    XCTAssertEqual(closed, 1)
                }
            }
        }
    }

    func testInFlightTracesStartOnLogicalEdgesAndSplitSymmetrically() {
        let bounds = CGRect(x: 0, y: 0, width: 240, height: 60)
        for rtl in [true, false] {
            func trace(_ route: FocusTrace.Route) -> CGRect {
                FocusTrace(route: route, radius: 12, inset: 1, rtl: rtl, progress: 0.12)
                    .path(in: bounds).boundingRect
            }
            let one = trace(.circuit)
            XCTAssertEqual(rtl ? one.maxX : one.minX, rtl ? 239 : 1, accuracy: 0.01)
            XCTAssertEqual(one.maxY, bounds.midY, accuracy: 0.01)
            XCTAssertEqual(one.minY, 1, accuracy: 0.01)
            let two = trace(.split)
            XCTAssertEqual(two.midY, bounds.midY, accuracy: 0.1)
            XCTAssertLessThan(two.width, one.width)
            XCTAssertEqual(trace(.bottom).minY, 59, accuracy: 0.01)
            XCTAssertEqual(trace(.quarters), bounds.insetBy(dx: 1, dy: 1))
        }
    }

    func testNewStylesAndConfigurationRoundTrip() {
        let styles: [CraftedStyle] = [
            .slideUp, .shrinkUp, .centerUnderline, .splitUnderline, .trace,
            .splitTrace, .gradientTrace, .cornerTrace, .focusSweep, .searchGlow, .floatingEdge,
        ]
        for style in styles {
            XCTAssertEqual(CraftedStyle(rawValue: style.rawValue), style)
            XCTAssertGreaterThanOrEqual(style.radius, 0)
        }
        XCTAssertEqual(styles.compactMap(\.traceRoute), [.circuit, .split, .bottom, .quarters])
        var config = CraftedConfiguration(style: .trace)
        config.title = .shrinkUp
        config.codeWave = true
        var override = CraftedConfiguration(style: .centerUnderline)
        override.codeWave = false
        config.merge(override)
        XCTAssertEqual(config.title, .shrinkUp)
        XCTAssertEqual(config.style, .centerUnderline)
        XCTAssertEqual(config.codeWave, false)
    }

    func testResolverCombinesTitleMetricsAndAccessibility() {
        for style in CraftedStyle.allCases {
            let result = ResolvedAppearance(
                style: style, metrics: .init(radius: 18, stroke: 1.25, alignment: .center),
                size: .regular, title: .shrinkUp, custom: false, narrow: false,
                code: false, affix: false, iconAllowed: true, width: 390)
            XCTAssertEqual(result.radius, 18)
            XCTAssertEqual(result.metrics.stroke, 1.25)
            XCTAssertEqual(result.placement, .shrinkUp)
            XCTAssertEqual(result.alignment, .center)
            XCTAssertGreaterThanOrEqual(result.minHeight, 66)
            XCTAssertEqual(result.defaults.traceRoute, style.traceRoute)
            let narrow = ResolvedAppearance(
                style: style, metrics: .init(), size: .regular, title: .shrinkUp,
                custom: false, narrow: true, code: false, affix: false, iconAllowed: true, width: 180)
            XCTAssertEqual(narrow.placement, .above)
            XCTAssertFalse(narrow.icon)
        }
        XCTAssertEqual(CraftedStyle.allCases.count, 48)
        XCTAssertEqual(CraftedStyle.adaptive.resolved(for: .email), .notched)
    }

    func testProgressSamplesAndResizing() {
        for rtl in [false, true] {
            for origin in [FocusUnderline.Origin.leading, .center, .split] {
                for progress in [CGFloat(0), 0.25, 0.5, 0.75, 1] {
                    let rect = CGRect(x: 0, y: 0, width: 200, height: 3)
                    let path = FocusUnderline(origin: origin, rtl: rtl, progress: progress).path(in: rect)
                    if progress == 0 {
                        XCTAssertTrue(path.isEmpty)
                        continue
                    }
                    if origin == .leading {
                        XCTAssertEqual(path.boundingRect.width, 200 * progress, accuracy: 0.01)
                        XCTAssertEqual(path.boundingRect.minX, rtl ? 200 * (1 - progress) : 0)
                    } else if origin == .center {
                        XCTAssertEqual(path.boundingRect.midX, 100)
                        XCTAssertEqual(path.boundingRect.width, 200 * progress, accuracy: 0.01)
                    } else {
                        XCTAssertEqual(path.boundingRect, rect)
                    }
                }
            }
            for route in FocusTrace.Route.allCases {
                for radius in [CGFloat(0), 14, 999] {
                    for size in [CGSize(width: 240, height: 56), CGSize(width: 170, height: 100)] {
                        let rect = CGRect(origin: .zero, size: size)
                        var trace = FocusTrace(route: route, radius: radius, inset: 1.5, rtl: rtl, progress: 0)
                        for progress in [CGFloat(0), 0.25, 0.5, 0.75, 1, 0.75, 0.5, 0.25, 0] {
                            trace.animatableData = progress
                            let path = trace.path(in: rect)
                            XCTAssertEqual(path.isEmpty, progress == 0)
                            if progress > 0 { XCTAssertTrue(rect.contains(path.boundingRect)) }
                        }
                    }
                }
            }
        }
    }

    func testShakeOnlyForBlockingErrors() {
        XCTAssertFalse(ShakePolicy.shouldTrigger(.neutral))
        XCTAssertFalse(ShakePolicy.shouldTrigger(.checking))
        XCTAssertFalse(ShakePolicy.shouldTrigger(.valid))
        XCTAssertFalse(
            ShakePolicy.shouldTrigger(.issue(.init(id: "advice", severity: .warning, message: "Check"))))
        XCTAssertTrue(ShakePolicy.shouldTrigger(.issue(.init(id: "invalid", message: "Enter a value"))))
    }

    func testCodeWaveTracksOnlyTheCurrentlyValidRevision() {
        func wave(
            _ visible: CraftedStatus, _ validated: CraftedStatus, _ count: Int, _ revision: UInt64,
            enabled: Bool = true
        ) -> UInt64? {
            CodeWavePolicy.revision(
                enabled: enabled, visibleStatus: visible, validatedStatus: validated,
                count: count, expected: 6, revision: revision)
        }
        XCTAssertNil(wave(.valid, .neutral, 6, 1))
        XCTAssertNil(wave(.checking, .checking, 6, 2))
        XCTAssertNil(wave(.valid, .valid, 5, 3))
        XCTAssertEqual(wave(.valid, .valid, 6, 4), 4)
        XCTAssertEqual(wave(.valid, .valid, 6, 5), 5)
        XCTAssertNil(wave(.neutral, .neutral, 0, 6))
        XCTAssertNil(wave(.valid, .valid, 6, 7, enabled: false))
    }
}
