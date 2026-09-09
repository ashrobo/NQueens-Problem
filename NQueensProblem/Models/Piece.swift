//
//  Piece.swift
//  NQueensProblem
//
//  Created by Ash on 29/01/2026.
//


enum PieceType {
    case queen
    case knight
    
    func icon() -> String {
        String(describing: self)
    }
}

protocol Piece {
    var type: PieceType { get }
    
    func isValidPosition(_ position: Position, size: Int) -> Bool
    func allConflictingSquares(piecePositions: Set<Position>) -> Set<Position>
    func hasConflicts(piecePositions: Set<Position>) -> Bool
    func areInConflict(_ pos1: Position, _ pos2: Position) -> Bool
    func squaresBetween(_ pos1: Position, _ pos2: Position) -> Set<Position>
}
