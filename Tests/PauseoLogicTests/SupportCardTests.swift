import XCTest
@testable import PauseoLogic

final class SupportCardTests: XCTestCase {
    private let root = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()

    private func bundledCards() throws -> [SupportCard] {
        let url = root.appendingPathComponent("Pauseo/SupportCards/support_cards.json")
        return try JSONDecoder().decode([SupportCard].self, from: Data(contentsOf: url))
    }

    func testCardsAreUniqueAndFillARound() throws {
        let cards = try bundledCards()
        XCTAssertGreaterThanOrEqual(cards.count, 12)
        XCTAssertEqual(Set(cards.map(\.id)).count, cards.count)
    }

    func testEveryCardHasEnglishTranslation() throws {
        let url = root.appendingPathComponent("Pauseo/Localizable.xcstrings")
        let catalog = try XCTUnwrap(JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? [String: Any])
        let strings = try XCTUnwrap(catalog["strings"] as? [String: Any])
        for card in try bundledCards() {
            let entry = strings[card.text] as? [String: Any]
            let localizations = entry?["localizations"] as? [String: Any]
            XCTAssertNotNil(localizations?["en"], "Brak EN: \(card.id)")
        }
    }

    func testRoundHasTwelveDifferentCards() throws {
        let sequence = SupportCardLibrary.buildSequence(from: try bundledCards())
        XCTAssertEqual(sequence.count, 12)
        XCTAssertEqual(Set(sequence.map(\.id)).count, 12)
    }

    func testSecondRoundPrefersUnseenCards() throws {
        let cards = try bundledCards()
        let first = Set(SupportCardLibrary.buildSequence(from: cards).map(\.id))
        let second = Set(SupportCardLibrary.buildSequence(from: cards, excluding: first).map(\.id))
        let unseen = Set(cards.map(\.id)).subtracting(first)
        XCTAssertEqual(second.intersection(unseen).count, min(unseen.count, 12))
    }
}
