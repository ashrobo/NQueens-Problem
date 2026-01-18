import Foundation

struct GameBoard {
    let size: Int
    private(set) var queenPositions: Set<Position>

    init(size: Int) {
        self.size = size
        self.queenPositions = []
    }

    // MARK: - Queen Management

    mutating func placeQueen(at position: Position) {
        guard isValidPosition(position) else { return }
        guard queenPositions.count < size else { return }
        queenPositions.insert(position)
    }

    mutating func removeQueen(at position: Position) {
        queenPositions.remove(position)
    }

    mutating func toggleQueen(at position: Position) {
        if hasQueen(at: position) {
            removeQueen(at: position)
        } else {
            placeQueen(at: position)
        }
    }

    func hasQueen(at position: Position) -> Bool {
        queenPositions.contains(position)
    }

    private func isValidPosition(_ position: Position) -> Bool {
        position.row >= 0 && position.row < size &&
        position.column >= 0 && position.column < size
    }

    // MARK: - Conflict Detection

    /// Returns all squares that should be highlighted due to conflicts.
    /// This includes only squares BETWEEN conflicting queen pairs, not the queens themselves.
    func allConflictingSquares() -> Set<Position> {
        var conflictSquares = Set<Position>()
        let queensArray = Array(queenPositions)

        for i in 0..<queensArray.count {
            for j in (i + 1)..<queensArray.count {
                let queen1 = queensArray[i]
                let queen2 = queensArray[j]

                if areInConflict(queen1, queen2) {
                    conflictSquares.insert(queen1)
                    conflictSquares.insert(queen2)
                    let between = squaresBetween(queen1, queen2)
                    conflictSquares.formUnion(between)
                }
            }
        }

        return conflictSquares
    }

    /// Checks if any queens are in conflict
    func hasConflicts() -> Bool {
        let queensArray = Array(queenPositions)

        for i in 0..<queensArray.count {
            for j in (i + 1)..<queensArray.count {
                if areInConflict(queensArray[i], queensArray[j]) {
                    return true
                }
            }
        }

        return false
    }

    /// Checks if two positions are in conflict (same row, column, or diagonal)
    func areInConflict(_ pos1: Position, _ pos2: Position) -> Bool {
        // Same row
        if pos1.row == pos2.row { return true }
        // Same column
        if pos1.column == pos2.column { return true }
        // Same diagonal
        if abs(pos1.row - pos2.row) == abs(pos1.column - pos2.column) { return true }
        return false
    }

    /// Returns all squares between two positions (exclusive of the positions themselves)
    func squaresBetween(_ pos1: Position, _ pos2: Position) -> Set<Position> {
        var squares = Set<Position>()

        let rowDiff = pos2.row - pos1.row
        let colDiff = pos2.column - pos1.column

        // Determine step direction
        let rowStep = rowDiff == 0 ? 0 : (rowDiff > 0 ? 1 : -1)
        let colStep = colDiff == 0 ? 0 : (colDiff > 0 ? 1 : -1)

        var currentRow = pos1.row + rowStep
        var currentCol = pos1.column + colStep

        // Walk from pos1 toward pos2 (exclusive of endpoints)
        while currentRow != pos2.row || currentCol != pos2.column {
            squares.insert(Position(row: currentRow, column: currentCol))
            currentRow += rowStep
            currentCol += colStep
        }

        return squares
    }

    // MARK: - Win Condition

    var isSolved: Bool {
        queenPositions.count == size && !hasConflicts()
    }

    // MARK: - Reset

    mutating func reset() {
        queenPositions.removeAll()
    }
}
