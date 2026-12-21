import SwiftUI

#if !os(tvOS) && !os(watchOS)
    /// A native selection may briefly outlive the draft it was created from.
    /// Do not pass an out-of-bounds index to SwiftUI's UTF-16 text bridge.
    enum EditorSelection {
        static func range(_ selection: TextSelection?, in text: String) -> Range<String.Index>? {
            guard let selection, case .selection(let range) = selection.indices,
                range.lowerBound >= text.startIndex, range.upperBound <= text.endIndex,
                let lower = range.lowerBound.samePosition(in: text),
                let upper = range.upperBound.samePosition(in: text)
            else { return nil }
            return lower..<upper
        }

        static func validated(_ selection: TextSelection?, in text: String) -> TextSelection? {
            guard range(selection, in: text) != nil else { return nil }
            return selection
        }
    }
#endif
