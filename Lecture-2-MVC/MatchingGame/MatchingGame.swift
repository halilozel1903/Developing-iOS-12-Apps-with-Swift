/// The model. It knows the rules, and nothing about buttons or emoji.
class MatchingGame {

    private(set) var cards = [Card]()

    /// The only card that is face up, or nil when there are none or two.
    private var indexOfOneAndOnlyFaceUpCard: Int?

    init(numberOfPairsOfCards: Int) {
        for identifier in 0..<numberOfPairsOfCards {
            // Card is a struct, so the array gets two copies.
            let card = Card(identifier: identifier)
            cards += [card, card]
        }
        cards.shuffle()
    }

    func chooseCard(at index: Int) {
        guard !cards[index].isMatched else { return }

        if let matchIndex = indexOfOneAndOnlyFaceUpCard, matchIndex != index {
            // One card is face up. Check if this one matches it.
            if cards[matchIndex].identifier == cards[index].identifier {
                cards[matchIndex].isMatched = true
                cards[index].isMatched = true
            }
            cards[index].isFaceUp = true
            indexOfOneAndOnlyFaceUpCard = nil
        } else {
            // No card or two cards are face up. Turn them down and start with this one.
            for flipDownIndex in cards.indices {
                cards[flipDownIndex].isFaceUp = false
            }
            cards[index].isFaceUp = true
            indexOfOneAndOnlyFaceUpCard = index
        }
    }
}
