import XCTest
@testable import Nightread

@MainActor
final class NightreadTests: XCTestCase {
    var store: Store!

    override func setUp() {
        super.setUp()
        store = Store()
    }

    func testSeedDataIsBelowFreeLimit() {
        XCTAssertLessThan(store.entries.count, Store.freeLimit)
    }

    func testAddIncreasesCount() {
        let before = store.entries.count
        let added = store.add(Entry(date: Date(), bookTitle: "Test", pagesRead: 20, rating: 4))
        XCTAssertTrue(added)
        XCTAssertEqual(store.entries.count, before + 1)
    }

    func testAddRespectsFreeLimit() {
        for _ in 0..<(Store.freeLimit + 5) {
            _ = store.add(Entry(date: Date(), bookTitle: "Test", pagesRead: 20, rating: 4))
        }
        XCTAssertEqual(store.entries.count, Store.freeLimit)
    }

    func testIsAtLimitBecomesTrue() {
        for _ in 0..<Store.freeLimit {
            _ = store.add(Entry(date: Date(), bookTitle: "Test", pagesRead: 20, rating: 4))
        }
        XCTAssertTrue(store.isAtLimit)
    }

    func testDeleteRemovesItem() {
        _ = store.add(Entry(date: Date(), bookTitle: "Test", pagesRead: 20, rating: 4))
        let before = store.entries.count
        store.delete(at: IndexSet(integer: 0))
        XCTAssertEqual(store.entries.count, before - 1)
    }

    func testAddBeyondLimitReturnsFalse() {
        for _ in 0..<Store.freeLimit {
            _ = store.add(Entry(date: Date(), bookTitle: "Test", pagesRead: 20, rating: 4))
        }
        let result = store.add(Entry(date: Date(), bookTitle: "Test", pagesRead: 20, rating: 4))
        XCTAssertFalse(result)
    }

    func testDeleteSpecificItem() {
        let item = Entry(date: Date(), bookTitle: "Test", pagesRead: 20, rating: 4)
        _ = store.add(item)
        let before = store.entries.count
        store.delete(item)
        XCTAssertEqual(store.entries.count, before - 1)
    }
}
