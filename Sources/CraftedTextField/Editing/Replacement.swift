import Foundation

/// Maps a native replacement to an accepted draft and a Character offset.
struct Replacement: Equatable {
    let value: String
    let caret: Int

    static func apply(
        old: String, proposed: String, limit: Int?, digits: Bool = false,
        selection: Range<Int>? = nil
    ) -> Self {
        var start = zip(old, proposed).prefix(while: ==).count
        var tail = zip(old.dropFirst(start).reversed(), proposed.dropFirst(start).reversed()).prefix(while: ==)
            .count
        if let selection, selection.lowerBound >= 0, selection.upperBound <= old.count {
            let left = selection.lowerBound
            let right = old.count - selection.upperBound
            if proposed.count >= left + right && proposed.prefix(left) == old.prefix(left)
                && proposed.suffix(right) == old.suffix(right)
            {
                start = left
                tail = right
            }
        }
        let change = String(proposed.dropFirst(start).dropLast(tail))
        var insert = digits ? Digits.convert(change) : change
        if let limit, limit > 0 {
            insert = String(insert.prefix(max(0, limit - start - tail)))
        }
        let left = String(old.prefix(start)) + insert
        return Self(value: left + old.suffix(tail), caret: left.count)
    }
}
