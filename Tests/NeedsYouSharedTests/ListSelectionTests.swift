import XCTest
@testable import NeedsYouShared

final class ListSelectionTests: XCTestCase {
    private let order = ["a", "b", "c", "d", "e"]

    func testNextIsTheRowAfterTheLastRemoved() {
        XCTAssertEqual(ListSelection.next(after: ["b"], in: order), "c")
        XCTAssertEqual(ListSelection.next(after: ["b", "c"], in: order), "d")
        XCTAssertEqual(ListSelection.next(after: ["a", "c"], in: order), "d")
    }

    func testNextFallsBackToTheRowBeforeAtTheEnd() {
        XCTAssertEqual(ListSelection.next(after: ["e"], in: order), "d")
        XCTAssertEqual(ListSelection.next(after: ["d", "e"], in: order), "c")
        XCTAssertNil(ListSelection.next(after: Set(order), in: order))
        XCTAssertNil(ListSelection.next(after: ["x"], in: order))
    }

    func testSelectionAfterRemoving() {
        // Deleting what is selected moves to the next row.
        XCTAssertEqual(ListSelection.afterRemoving(["b", "c"], from: ["b", "c"], in: order), ["d"])
        // Deleting a row from its context menu keeps the rest of the selection.
        XCTAssertEqual(ListSelection.afterRemoving(["a"], from: ["a", "d"], in: order), ["d"])
        XCTAssertEqual(ListSelection.afterRemoving(["a"], from: ["d"], in: order), ["d"])
        XCTAssertEqual(ListSelection.afterRemoving(["a"], from: [], in: order), [])
    }

    func testMarkHeardFollowsMail() {
        XCTAssertNil(ListSelection.markHeard([]))
        XCTAssertEqual(ListSelection.markHeard([false]), true)
        XCTAssertEqual(ListSelection.markHeard([true]), false)
        XCTAssertEqual(ListSelection.markHeard([true, false, true]), true)
        XCTAssertEqual(ListSelection.markHeard([true, true]), false)
    }

    func testTitlesSayHowManyTheyActOn() {
        XCTAssertEqual(ListSelection.title("Delete", 1, "Voicemail"), "Delete")
        XCTAssertEqual(ListSelection.title("Delete", 3, "Voicemail"), "Delete 3 Voicemails")
        XCTAssertEqual(ListSelection.count(1, "Conversation"), "1 Conversation")
        XCTAssertEqual(ListSelection.count(2, "Conversation"), "2 Conversations")
    }

    private struct Item: Identifiable, Equatable { var id: String; var at: Int }

    func testRestorePutsItemsBackInOrder() {
        let list = [Item(id: "a", at: 1), Item(id: "c", at: 3), Item(id: "e", at: 5)]
        let back = ListSelection.restore([Item(id: "d", at: 4), Item(id: "b", at: 2), Item(id: "f", at: 6)], into: list) { $0.at < $1.at }
        XCTAssertEqual(back.map(\.id), ["a", "b", "c", "d", "e", "f"])
        // Twice (undo after a redo that found nothing): no duplicates.
        XCTAssertEqual(ListSelection.restore([Item(id: "c", at: 3)], into: list) { $0.at < $1.at }.map(\.id), ["a", "c", "e"])
        // Newest first, as the conversation history is kept.
        let newest = [Item(id: "e", at: 5), Item(id: "a", at: 1)]
        XCTAssertEqual(ListSelection.restore([Item(id: "c", at: 3)], into: newest) { $0.at > $1.at }.map(\.id), ["e", "c", "a"])
    }
}
