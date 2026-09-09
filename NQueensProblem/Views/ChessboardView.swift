import SwiftUI

struct ChessboardView: View {
    let boardSize: Int
    let peice: Piece
    let queenPositions: Set<Position>
    let conflictingSquares: Set<Position>
    let onSquareTapped: (Position) -> Void

    var body: some View {
        GeometryReader { geometry in
            let squareSize = geometry.size.width / CGFloat(boardSize)

            LazyVGrid(
                columns: Array(repeating: GridItem(.fixed(squareSize), spacing: 0), count: boardSize),
                spacing: 0
            ) {
                ForEach(0..<(boardSize * boardSize), id: \.self) { index in
                    let row = index / boardSize
                    let column = index % boardSize
                    let position = Position(row: row, column: column)

                    SquareView(
                        hasPeice: queenPositions.contains(position),
                        icon: peice.type.icon(),
                        isConflicting: conflictingSquares.contains(position),
                        isLightSquare: (row + column) % 2 == 0,
                        size: squareSize
                    )
                    .onTapGesture {
                        onSquareTapped(position)
                    }
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    ChessboardView(
        boardSize: 4,
        peice: Queen(),
        queenPositions: [Position(row: 0, column: 1), Position(row: 1, column: 3)],
        conflictingSquares: [],
        onSquareTapped: { _ in }
    )
    .frame(width: 300, height: 300)
}
