//
//  ContentView.swift
//  NQueensProblem
//
//  Created by Ash on 17/01/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = GameViewModel(piece: Knight())

    private let boardSizes = Array(4...12)

    var body: some View {
        let isSolved = viewModel.isSolved

        GeometryReader { geometry in
            let isCompact = geometry.size.height < 600
            let boardSize = max(1, min(geometry.size.width - 32, geometry.size.height * 0.6))

            VStack(spacing: isCompact ? 12 : 20) {
                Text("N-Queens Puzzle")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                VStack(spacing: 8) {
                    Text("Board Size")
                        .font(.headline)

                    FlowLayout(spacing: 8) {
                        ForEach(boardSizes, id: \.self) { size in
                            BoardSizeCapsule(
                                size: size,
                                isSelected: viewModel.selectedSize == size,
                                onTap: {
                                    viewModel.selectedSize = size
                                }
                            )
                        }
                    }
                    .padding(.horizontal)
                }

                HStack {
                    Text("Queens: \(viewModel.queensPlaced)/\(viewModel.board.size)")
                        .font(.headline)
                    Spacer()
                    Text("Remaining: \(viewModel.queensRemaining)")
                        .font(.headline)
                }
                .padding(.horizontal)

                ChessboardView(
                    boardSize: viewModel.board.size,
                    peice: viewModel.board.piece,
                    queenPositions: viewModel.board.piecePositions,
                    conflictingSquares: viewModel.conflictingSquares,
                    onSquareTapped: { position in
                        viewModel.toggleQueen(at: position)
                    }
                )
                .frame(width: boardSize, height: boardSize)

                Button("Reset") {
                    viewModel.resetBoard()
                }
                .buttonStyle(.bordered)
                .controlSize(.large)

                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .overlay {
            if isSolved {
                WinView(
                    boardSize: viewModel.board.size,
                    onPlayAgain: {
                        viewModel.resetBoard()
                    }
                )
            }
        }
    }
}

#Preview {
    ContentView()
}
