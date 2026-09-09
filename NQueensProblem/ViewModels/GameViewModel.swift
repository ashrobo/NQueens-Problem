import SwiftUI

@Observable
class GameViewModel {
    private(set) var piece: Piece
    private(set) var board: GameBoard
    
    var selectedSize: Int {
        didSet {
            if selectedSize != oldValue {
                changeBoardSize(to: selectedSize)
            }
        }
    }

    init(size: Int = 8, piece: Piece) {
        self.selectedSize = size
        self.piece = piece
        self.board = GameBoard(size: size, piece: piece)
    }

    // MARK: - Computed Properties

    var queensPlaced: Int {
        board.piecePositions.count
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
        board = GameBoard(size: size, piece: piece)
    }

    func toggleQueen(at position: Position) {
        board.togglePiece(at: position)
    }

    func resetBoard() {
        board.reset()
    }

    func hasQueen(at position: Position) -> Bool {
        board.hasPeice(at: position)
    }
}
