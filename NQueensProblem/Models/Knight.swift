//
//  Kinigh.swift
//  NQueensProblem
//
//  Created by Ash on 29/01/2026.
//

struct Knight: Piece {
    var type: PieceType = .knight
    
    func isValidPosition(_ position: Position, size: Int) -> Bool {
        position.row >= 0 && position.row < size &&
        position.column >= 0 && position.column < size
    }
    
    /// Returns all squares that should be highlighted due to conflicts.
    func allConflictingSquares(piecePositions: Set<Position>) -> Set<Position> {
        var conflictSquares = Set<Position>()
        let knightsArray = Array(piecePositions)

        for i in 0..<knightsArray.count {
            for j in (i + 1)..<knightsArray.count {
                let queen1 = knightsArray[i]
                let queen2 = knightsArray[j]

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
    func hasConflicts(piecePositions: Set<Position>) -> Bool {
        let knightsArray = Array(piecePositions)

        for i in 0..<knightsArray.count {
            for j in (i + 1)..<knightsArray.count {
                if areInConflict(knightsArray[i], knightsArray[j]) {
                    return true
                }
            }
        }

        return false
    }

    /// Checks if two positions are in conflict (same row, column, or diagonal)
    func areInConflict(_ pos1: Position, _ pos2: Position) -> Bool {
        
        // Same row
        if pos1.row == pos2.row + 2 && pos1.column == pos2.column + 1 { return true }
        
        if pos1.row == pos2.row - 2 && pos1.column == pos2.column + 1 { return true }
        
        if pos1.row == pos2.row - 2 && pos1.column == pos2.column - 1 { return true }
        
        if pos1.row == pos2.row + 2 && pos1.column == pos2.column - 1 { return true }
        
        return false
    }

    /// Returns all squares between two positions (exclusive of the positions themselves)
    func squaresBetween(_ pos1: Position, _ pos2: Position) -> Set<Position> {
        var squares = Set<Position>()

        let rowDiff = pos2.row - pos1.row
        let colDiff = pos2.column - pos1.column

        // Determine step direction
        let rowStep = rowDiff == 0 ? 0 : (rowDiff > 0 ? 2 : -2)
        let colStep = colDiff == 0 ? 0 : (colDiff > 0 ? 2 : -2)

        var currentRow = pos1.row + rowStep
        var currentCol = pos1.column + colStep
        
        for _ in 0..<8 {
            squares.insert(Position(row: currentRow, column: currentCol))
            currentRow += rowStep
            currentCol += colStep
        }
        
        // Walk from pos1 toward pos2 (exclusive of endpoints)
//        while currentRow != pos2.row || currentCol != pos2.column {
//            squares.insert(Position(row: currentRow, column: currentCol))
//            currentRow += rowStep
//            currentCol += colStep
//        }

        return squares
    }
}
