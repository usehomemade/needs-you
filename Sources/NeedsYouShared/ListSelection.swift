import Foundation

/// The logic behind the Voicemails and Conversations lists' multi-select (TASK-74),
/// kept apart from the views so it is tested.
public enum ListSelection {
    /// The row to select after `removed` leave `order` (the rows as shown), as in Mail:
    /// the first row after the last removed one, else the last row before it. Nil when none is left.
    public static func next(after removed: Set<String>, in order: [String]) -> String? {
        guard let last = order.lastIndex(where: removed.contains) else { return nil }
        if let after = order[(last + 1)...].first(where: { !removed.contains($0) }) { return after }
        return order[..<last].last(where: { !removed.contains($0) })
    }

    /// The selection once `removed` are gone: unchanged when it kept some rows, else the next row.
    public static func afterRemoving(_ removed: Set<String>, from selection: Set<String>, in order: [String]) -> Set<String> {
        let kept = selection.subtracting(removed)
        if !kept.isEmpty || selection.isEmpty { return kept }
        return next(after: removed, in: order).map { [$0] } ?? []
    }

    /// What Mark as Heard / Mark as Unheard sets, like Mail's Mark as Read: heard when any
    /// of them is unheard, unheard when all are heard. Nil for nothing selected.
    public static func markHeard(_ heard: [Bool]) -> Bool? {
        heard.isEmpty ? nil : heard.contains(false)
    }

    /// "Delete" for one, "Delete 3 Voicemails" for several.
    public static func title(_ verb: String, _ count: Int, _ noun: String) -> String {
        count <= 1 ? verb : "\(verb) \(count) \(noun)s"
    }

    /// "1 Voicemail", "3 Voicemails".
    public static func count(_ n: Int, _ noun: String) -> String {
        "\(n) \(noun)\(n == 1 ? "" : "s")"
    }

    /// Undo of a delete: puts `items` back into `list` where they belong by `before`,
    /// leaving the rest of `list` in its order. Items already in it are skipped.
    public static func restore<T: Identifiable>(_ items: [T], into list: [T], by before: (T, T) -> Bool) -> [T] {
        var out = list
        let have = Set(list.map(\.id))
        for item in items where !have.contains(item.id) {
            let i = out.firstIndex { before(item, $0) } ?? out.endIndex
            out.insert(item, at: i)
        }
        return out
    }
}
