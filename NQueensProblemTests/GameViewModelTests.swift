import Testing
@testable import NQueensProblem

struct GameViewModelTests {

    // MARK: - Initialization

    @Test func initializesWithDefaultSize() {
        let viewModel = GameViewModel()
        #expect(viewModel.selectedSize == 8)
        #expect(viewModel.board.size == 8)
    }

    @Test func initializesWithCustomSize() {
        let viewModel = GameViewModel(size: 4)
        #expect(viewModel.selectedSize == 4)
        #expect(viewModel.board.size == 4)
    }

    @Test func initializesWithEmptyBoard() {
        let viewModel = GameViewModel()
        #expect(viewModel.queensPlaced == 0)
        #expect(viewModel.queensRemaining == 8)
    }

    // MARK: - Board Size Changes

    @Test func changeBoardSizeCreatesNewBoard() {
        let viewModel = GameViewModel(size: 4)
        viewModel.toggleQueen(at: Position(row: 0, column: 0))

        viewModel.changeBoardSize(to: 8)

        #expect(viewModel.board.size == 8)
        #expect(viewModel.queensPlaced == 0)
    }

    @Test func selectedSizeTriggersNewBoard() {
        let viewModel = GameViewModel(size: 4)
        viewModel.toggleQueen(at: Position(row: 0, column: 0))

        viewModel.selectedSize = 6

        #expect(viewModel.board.size == 6)
        #expect(viewModel.queensPlaced == 0)
    }

    // MARK: - Queen Placement

    @Test func toggleQueenPlacesOnEmptySquare() {
        let viewModel = GameViewModel(size: 4)

        viewModel.toggleQueen(at: Position(row: 0, column: 0))

        #expect(viewModel.hasQueen(at: Position(row: 0, column: 0)))
        #expect(viewModel.queensPlaced == 1)
    }

    @Test func toggleQueenRemovesExistingQueen() {
        let viewModel = GameViewModel(size: 4)

        viewModel.toggleQueen(at: Position(row: 0, column: 0))
        viewModel.toggleQueen(at: Position(row: 0, column: 0))

        #expect(!viewModel.hasQueen(at: Position(row: 0, column: 0)))
        #expect(viewModel.queensPlaced == 0)
    }

    // MARK: - Queens Remaining

    @Test func queensRemainingCalculation() {
        let viewModel = GameViewModel(size: 4)

        #expect(viewModel.queensRemaining == 4)

        viewModel.toggleQueen(at: Position(row: 0, column: 1))
        #expect(viewModel.queensRemaining == 3)

        viewModel.toggleQueen(at: Position(row: 1, column: 3))
        #expect(viewModel.queensRemaining == 2)
    }

    // MARK: - Win Condition

    @Test func isSolvedReturnsFalseInitially() {
        let viewModel = GameViewModel(size: 4)
        #expect(!viewModel.isSolved)
    }

    @Test func isSolvedReturnsTrueOnValidSolution() {
        let viewModel = GameViewModel(size: 4)

        // Valid 4-queens solution
        viewModel.toggleQueen(at: Position(row: 0, column: 1))
        viewModel.toggleQueen(at: Position(row: 1, column: 3))
        viewModel.toggleQueen(at: Position(row: 2, column: 0))
        viewModel.toggleQueen(at: Position(row: 3, column: 2))

        #expect(viewModel.isSolved)
    }

    @Test func isSolvedReturnsFalseWithConflicts() {
        let viewModel = GameViewModel(size: 4)

        // 4 queens but with conflicts
        viewModel.toggleQueen(at: Position(row: 0, column: 0))
        viewModel.toggleQueen(at: Position(row: 1, column: 1))
        viewModel.toggleQueen(at: Position(row: 2, column: 2))
        viewModel.toggleQueen(at: Position(row: 3, column: 3))

        #expect(!viewModel.isSolved)
    }

    // MARK: - Conflict Detection

    @Test func conflictingSquaresEmptyWithNoConflicts() {
        let viewModel = GameViewModel(size: 4)
        viewModel.toggleQueen(at: Position(row: 0, column: 1))
        viewModel.toggleQueen(at: Position(row: 1, column: 3))

        #expect(viewModel.conflictingSquares.isEmpty)
    }

    @Test func conflictingSquaresDetectsConflicts() {
        let viewModel = GameViewModel(size: 4)
        viewModel.toggleQueen(at: Position(row: 0, column: 0))
        viewModel.toggleQueen(at: Position(row: 0, column: 3))

        let conflicting = viewModel.conflictingSquares

        #expect(conflicting.contains(Position(row: 0, column: 1)))
        #expect(conflicting.contains(Position(row: 0, column: 2)))
    }

    // MARK: - Reset

    @Test func resetBoardClearsQueens() {
        let viewModel = GameViewModel(size: 4)
        viewModel.toggleQueen(at: Position(row: 0, column: 0))
        viewModel.toggleQueen(at: Position(row: 1, column: 2))

        viewModel.resetBoard()

        #expect(viewModel.queensPlaced == 0)
    }

    @Test func resetBoardKeepsSize() {
        let viewModel = GameViewModel(size: 8)
        viewModel.toggleQueen(at: Position(row: 0, column: 0))

        viewModel.resetBoard()

        #expect(viewModel.board.size == 8)
        #expect(viewModel.selectedSize == 8)
    }
}
