import Foundation

struct GameBoard {
    let size: Int
    
    private(set) var piece: Piece
    private(set) var piecePositions: Set<Position>

    init(size: Int, piece: Piece) {
        self.size = size
        self.piece = piece
        self.piecePositions = []
    }

    mutating func placePeice(at position: Position) {
        guard isValidPosition(position) else { return }
        guard piecePositions.count < size else { return }
        piecePositions.insert(position)
    }

    mutating func removePiece(at position: Position) {
        piecePositions.remove(position)
    }

    mutating func togglePiece(at position: Position) {
        if hasPeice(at: position) {
             removePiece(at: position)
        } else {
            placePeice(at: position)
        }
    }

    func hasPeice(at position: Position) -> Bool {
        piecePositions.contains(position)
    }

    private func isValidPosition(_ position: Position) -> Bool {
        piece.isValidPosition(position, size: size)
    }

    // MARK: - Conflict Detection

    /// Returns all squares that should be highlighted due to conflicts.
    func allConflictingSquares() -> Set<Position> {
        piece.allConflictingSquares(piecePositions: piecePositions)
    }

    /// Checks if any queens are in conflict
    func hasConflicts() -> Bool {
        piece.hasConflicts(piecePositions: piecePositions)
    }

    /// Checks if two positions are in conflict (same row, column, or diagonal)
    func areInConflict(_ pos1: Position, _ pos2: Position) -> Bool {
        piece.areInConflict(pos1, pos2)
    }

    /// Returns all squares between two positions (exclusive of the positions themselves)
    func squaresBetween(_ pos1: Position, _ pos2: Position) -> Set<Position> {
        piece.squaresBetween(pos1, pos2)
    }

    // MARK: - Win Condition

    var isSolved: Bool {
        piecePositions.count == size && !hasConflicts()
    }

    // MARK: - Reset

    mutating func reset() {
        piecePositions.removeAll()
    }
}
