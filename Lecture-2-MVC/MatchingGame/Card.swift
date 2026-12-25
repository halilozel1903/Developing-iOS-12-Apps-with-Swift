/// One card of the game. It knows its state, but not its emoji: that belongs to the view.
struct Card {
    var isFaceUp = false
    var isMatched = false
    /// The two cards of a pair have the same identifier.
    let identifier: Int
}
