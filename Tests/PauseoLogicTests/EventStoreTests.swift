import XCTest
@testable import PauseoLogic

final class EventStoreTests: XCTestCase {
    override func setUp() { EventStore().deleteAll() }
    override func tearDown() { EventStore().deleteAll() }

    private func craving(_ id: UUID = UUID(), _ outcome: GuidedLoopOutcome?) -> CravingEvent {
        CravingEvent(id: id, timestamp: Date(), trigger: nil, action: nil,
                     completed: true, guidedLoopOutcome: outcome)
    }

    func testUpsertNeverDuplicatesASession() {
        let store = EventStore()
        let id = UUID()
        store.upsert(craving(id, nil))
        store.upsert(craving(id, .didNotSmoke))
        XCTAssertEqual(store.cravingEvents.count, 1)
        XCTAssertEqual(store.cravingEvents.first?.guidedLoopOutcome, .didNotSmoke)
    }

    func testSurvivedCountIgnoresSmokedAndSlips() {
        let store = EventStore()
        for outcome in [GuidedLoopOutcome.didNotSmoke, .postponed, .smoked] {
            store.upsert(craving(UUID(), outcome))
        }
        store.upsert(craving(UUID(), nil))
        store.save(SlipEvent(id: UUID(), timestamp: Date(), context: nil, recoveryAction: nil, completed: true))
        XCTAssertEqual(store.survivedCravingCount, 2)
    }

    func testEventsSurviveRelaunchAndDeleteAllRemovesThem() {
        let first = EventStore()
        first.upsert(craving(UUID(), .postponed))
        XCTAssertEqual(EventStore().cravingEvents.count, 1)
        first.deleteAll()
        XCTAssertTrue(EventStore().cravingEvents.isEmpty)
        XCTAssertTrue(EventStore().slipEvents.isEmpty)
    }

    /// Zapisane dane ze starszych wersji nie mają pól pętli — muszą się nadal czytać.
    func testOldStoredEventStillDecodes() throws {
        let json = #"{"id":"6F9619FF-8B86-D011-B42D-00C04FC964FF","timestamp":0,"completed":true}"#
        let event = try JSONDecoder().decode(CravingEvent.self, from: Data(json.utf8))
        XCTAssertNil(event.guidedLoopOutcome)
    }
}
