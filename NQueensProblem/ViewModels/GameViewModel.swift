import SwiftUI

@Observable
class GameViewModel {
    private(set) var board: GameBoard
    
    var selectedSize: Int {
        didSet {
            if selectedSize != oldValue {
                changeBoardSize(to: selectedSize)
            }
        }
    }

    init(size: Int = 8) {
        self.selectedSize = size
        self.board = GameBoard(size: size)
    }

    // MARK: - Computed Properties

    var queensPlaced: Int {
        board.queenPositions.count
    }

    var queensRemaining: Int {
        board.size - queensPlaced
    }

    var isSolved: Bool {
        board.isSolved
    }

    var conflictingSquares: Set<Position> {
        board.allConflictingSquares()
    }

    // MARK: - Actions

    func changeBoardSize(to size: Int) {
        board = GameBoard(size: size)
    }

    func toggleQueen(at position: Position) {
        board.toggleQueen(at: position)
    }

    func resetBoard() {
        board.reset()
    }

    func hasQueen(at position: Position) -> Bool {
        board.hasQueen(at: position)
    }
}
