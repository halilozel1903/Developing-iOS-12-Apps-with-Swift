# Matching Game

[![CI](https://github.com/halilozel1903/Developing-iOS-12-Apps-with-Swift/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/Developing-iOS-12-Apps-with-Swift/actions/workflows/ci.yml)

The card game from Stanford's CS193P course, *Developing iOS Apps with Swift*, built one lecture at a time with UIKit. Tap two cards. If they match, they leave the table.

| Lecture 1 | Lecture 2: a matching pair | Lecture 2: matched cards leave the board |
| :---: | :---: | :---: |
| <img src="docs/screenshots/lecture-1.png" width="220" alt="Lecture 1"> | <img src="docs/screenshots/lecture-2-pair.png" width="220" alt="Lecture 2: a matching pair"> | <img src="docs/screenshots/lecture-2-game.png" width="220" alt="Lecture 2: matched cards leave the board"> |

## Lectures

### [1: Introduction](Lecture-1-Introduction)

Four cards and a label. The view controller does everything: an array holds the emoji of each card, and a tap turns the card over.

What it shows: outlets, outlet collections and actions, `didSet`, optionals.

### [2: MVC](Lecture-2-MVC)

The game with its rules, on eight cards. The code is split into model, view and controller:

| | File | Role |
| :--- | :--- | :--- |
| Model | `Card.swift` | A struct with the state of one card |
| Model | `MatchingGame.swift` | A class with the rules. It knows nothing about buttons or emoji |
| View | `Main.storyboard` | The cards and the label |
| Controller | `ViewController.swift` | Passes taps to the model and shows its cards |

What it shows: the difference between a struct and a class, `lazy`, dictionaries.

## Requirements

- iOS 17 or later
- Xcode 27, Swift 6

Open the `MatchingGame.xcodeproj` of a lecture and run it. CI builds both apps and plays them on a simulator.

## License

[MIT](LICENSE)
