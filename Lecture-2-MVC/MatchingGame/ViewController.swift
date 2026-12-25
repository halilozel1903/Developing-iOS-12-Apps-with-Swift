import UIKit

/// The controller. It passes taps to the model and shows the model's cards on the buttons.
class ViewController: UIViewController {

    /// `lazy` creates the game on first use, when the buttons are already loaded.
    lazy var game = MatchingGame(numberOfPairsOfCards: (cardButtons.count + 1) / 2)

    /// Counts the taps. `didSet` runs after every change and updates the label.
    var flipCount = 0 {
        didSet {
            flipCountLabel.text = "Flips: \(flipCount)"
        }
    }

    @IBOutlet weak var flipCountLabel: UILabel!

    @IBOutlet var cardButtons: [UIButton]!

    @IBAction func touchCard(_ sender: UIButton) {
        guard let cardNumber = cardButtons.firstIndex(of: sender) else {
            print("The chosen card is not in cardButtons")
            return
        }
        // A matched card is out of the game.
        guard !game.cards[cardNumber].isMatched else { return }
        flipCount += 1
        game.chooseCard(at: cardNumber)
        updateViewFromModel()
    }

    func updateViewFromModel() {
        for index in cardButtons.indices {
            let button = cardButtons[index]
            let card = game.cards[index]

            if card.isFaceUp {
                button.setTitle(emoji(for: card), for: .normal)
                button.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            } else {
                button.setTitle("", for: .normal)
                button.backgroundColor = card.isMatched ? #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0) : #colorLiteral(red: 1, green: 0.5763723254, blue: 0, alpha: 1)
            }
        }
    }

    var emojiChoices = ["🦇", "😱", "🙀", "😈", "🎃", "👻", "🍭", "🍬", "🍎"]

    /// The emoji of each card, by the card's identifier.
    var emoji = [Int: String]()

    /// Picks a random emoji the first time a card is shown.
    func emoji(for card: Card) -> String {
        if emoji[card.identifier] == nil, let choice = emojiChoices.randomElement() {
            emoji[card.identifier] = choice
            emojiChoices.removeAll { $0 == choice }
        }
        return emoji[card.identifier] ?? "?"
    }
}
