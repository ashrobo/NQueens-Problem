import Testing
@testable import NQueensProblem

struct GameBoardTests {

    // MARK: - Initialization

    @Test func boardInitializesWithCorrectSize() {
        let board = GameBoard(size: 8)
        #expect(board.size == 8)
    }

    @Test func boardInitializesEmpty() {
        let board = GameBoard(size: 8)
        #expect(board.queenPositions.isEmpty)
    }

    // MARK: - Queen Placement

    @Test func canPlaceQueenOnEmptySquare() {
        var board = GameBoard(size: 4)
        board.placeQueen(at: Position(row: 0, column: 0))
        #expect(board.hasQueen(at: Position(row: 0, column: 0)))
    }

    @Test func canRemoveQueen() {
        var board = GameBoard(size: 4)
        board.placeQueen(at: Position(row: 0, column: 0))
        board.removeQueen(at: Position(row: 0, column: 0))
        #expect(!board.hasQueen(at: Position(row: 0, column: 0)))
    }

    @Test func toggleQueenPlacesOnEmptySquare() {
        var board = GameBoard(size: 4)
        board.toggleQueen(at: Position(row: 0, column: 0))
        #expect(board.hasQueen(at: Position(row: 0, column: 0)))
    }

    @Test func toggleQueenRemovesExistingQueen() {
        var board = GameBoard(size: 4)
        board.placeQueen(at: Position(row: 0, column: 0))
        board.toggleQueen(at: Position(row: 0, column: 0))
        #expect(!board.hasQueen(at: Position(row: 0, column: 0)))
    }

    @Test func hasQueenReturnsFalseForEmptySquare() {
        let board = GameBoard(size: 4)
        #expect(!board.hasQueen(at: Position(row: 0, column: 0)))
    }

    // MARK: - Conflict Detection

    @Test func detectsRowConflict() {
        var board = GameBoard(size: 4)
        let pos1 = Position(row: 0, column: 0)
        let pos2 = Position(row: 0, column: 3)
        #expect(board.areInConflict(pos1, pos2))

        board.placeQueen(at: pos1)
        board.placeQueen(at: pos2)
        #expect(board.hasConflicts())
    }

    @Test func detectsColumnConflict() {
        var board = GameBoard(size: 4)
        let pos1 = Position(row: 0, column: 0)
        let pos2 = Position(row: 3, column: 0)
        #expect(board.areInConflict(pos1, pos2))

        board.placeQueen(at: pos1)
        board.placeQueen(at: pos2)
        #expect(board.hasConflicts())
    }

    @Test func detectsDiagonalConflict() {
        var board = GameBoard(size: 4)
        let pos1 = Position(row: 0, column: 0)
        let pos2 = Position(row: 3, column: 3)
        #expect(board.areInConflict(pos1, pos2))

        board.placeQueen(at: pos1)
        board.placeQueen(at: pos2)
        #expect(board.hasConflicts())
    }

    @Test func detectsAntiDiagonalConflict() {
        var board = GameBoard(size: 4)
        let pos1 = Position(row: 0, column: 3)
        let pos2 = Position(row: 3, column: 0)
        #expect(board.areInConflict(pos1, pos2))

        board.placeQueen(at: pos1)
        board.placeQueen(at: pos2)
        #expect(board.hasConflicts())
    }

    @Test func noConflictForValidPlacement() {
        var board = GameBoard(size: 4)
        // These two positions are not in conflict
        let pos1 = Position(row: 0, column: 1)
        let pos2 = Position(row: 1, column: 3)
        #expect(!board.areInConflict(pos1, pos2))

        board.placeQueen(at: pos1)
        board.placeQueen(at: pos2)
        #expect(!board.hasConflicts())
    }

    // MARK: - Squares Between

    @Test func squaresBetweenRowConflict() {
        let board = GameBoard(size: 4)
        let pos1 = Position(row: 0, column: 0)
        let pos2 = Position(row: 0, column: 3)

        let between = board.squaresBetween(pos1, pos2)

        #expect(between.count == 2)
        #expect(between.contains(Position(row: 0, column: 1)))
        #expect(between.contains(Position(row: 0, column: 2)))
        // Should not include the endpoints
        #expect(!between.contains(pos1))
        #expect(!between.contains(pos2))
    }

    @Test func squaresBetweenColumnConflict() {
        let board = GameBoard(size: 4)
        let pos1 = Position(row: 0, column: 0)
        let pos2 = Position(row: 3, column: 0)

        let between = board.squaresBetween(pos1, pos2)

        #expect(between.count == 2)
        #expect(between.contains(Position(row: 1, column: 0)))
        #expect(between.contains(Position(row: 2, column: 0)))
    }

    @Test func squaresBetweenDiagonalConflict() {
        let board = GameBoard(size: 4)
        let pos1 = Position(row: 0, column: 0)
        let pos2 = Position(row: 3, column: 3)

        let between = board.squaresBetween(pos1, pos2)

        #expect(between.count == 2)
        #expect(between.contains(Position(row: 1, column: 1)))
        #expect(between.contains(Position(row: 2, column: 2)))
    }

    @Test func squaresBetweenAntiDiagonalConflict() {
        let board = GameBoard(size: 4)
        let pos1 = Position(row: 0, column: 3)
        let pos2 = Position(row: 3, column: 0)

        let between = board.squaresBetween(pos1, pos2)

        #expect(between.count == 2)
        #expect(between.contains(Position(row: 1, column: 2)))
        #expect(between.contains(Position(row: 2, column: 1)))
    }

    @Test func squaresBetweenAdjacentPositionsIsEmpty() {
        let board = GameBoard(size: 4)
        let pos1 = Position(row: 0, column: 0)
        let pos2 = Position(row: 0, column: 1)

        let between = board.squaresBetween(pos1, pos2)

        #expect(between.isEmpty)
    }

    // MARK: - All Conflicting Squares

    @Test func allConflictingSquaresExcludesQueens() {
        var board = GameBoard(size: 4)
        let pos1 = Position(row: 0, column: 0)
        let pos2 = Position(row: 0, column: 3)

        board.placeQueen(at: pos1)
        board.placeQueen(at: pos2)

        let conflicting = board.allConflictingSquares()

        // Should include squares between but NOT the queens themselves
        #expect(!conflicting.contains(pos1))
        #expect(!conflicting.contains(pos2))
        #expect(conflicting.contains(Position(row: 0, column: 1)))
        #expect(conflicting.contains(Position(row: 0, column: 2)))
    }

    @Test func allConflictingSquaresEmptyWithNoConflicts() {
        var board = GameBoard(size: 4)
        board.placeQueen(at: Position(row: 0, column: 1))
        board.placeQueen(at: Position(row: 1, column: 3))

        let conflicting = board.allConflictingSquares()

        #expect(conflicting.isEmpty)
    }

    // MARK: - Win Condition

    @Test func notSolvedWithFewerQueensThanSize() {
        var board = GameBoard(size: 4)
        board.placeQueen(at: Position(row: 0, column: 1))
        #expect(!board.isSolved)
    }

    @Test func notSolvedWithConflicts() {
        var board = GameBoard(size: 4)
        // Place 4 queens but with conflicts (all on same diagonal)
        board.placeQueen(at: Position(row: 0, column: 0))
        board.placeQueen(at: Position(row: 1, column: 1))
        board.placeQueen(at: Position(row: 2, column: 2))
        board.placeQueen(at: Position(row: 3, column: 3))
        #expect(!board.isSolved)
    }

    @Test func solvedWithValidFourQueens() {
        var board = GameBoard(size: 4)
        // Known valid 4-queens solution
        board.placeQueen(at: Position(row: 0, column: 1))
        board.placeQueen(at: Position(row: 1, column: 3))
        board.placeQueen(at: Position(row: 2, column: 0))
        board.placeQueen(at: Position(row: 3, column: 2))
        #expect(board.isSolved)
    }

    // MARK: - Reset

    @Test func resetClearsBoard() {
        var board = GameBoard(size: 4)
        board.placeQueen(at: Position(row: 0, column: 0))
        board.placeQueen(at: Position(row: 1, column: 2))
        board.reset()
        #expect(board.queenPositions.isEmpty)
    }

    @Test func resetKeepsSize() {
        var board = GameBoard(size: 8)
        board.placeQueen(at: Position(row: 0, column: 0))
        board.reset()
        #expect(board.size == 8)
    }
}
