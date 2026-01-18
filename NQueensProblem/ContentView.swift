//
//  ContentView.swift
//  NQueensProblem
//
//  Created by Ash on 17/01/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = GameViewModel()

    private let boardSizes = Array(4...12)

    var body: some View {
        let isSolved = viewModel.isSolved

        GeometryReader { geometry in
            let isCompact = geometry.size.height < 600
            let boardSize = min(geometry.size.width - 32, geometry.size.height * 0.6)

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
                    queenPositions: viewModel.board.queenPositions,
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

struct BoardSizeCapsule: View {
    let size: Int
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Text("\(size)x\(size)")
            .font(.subheadline)
            .fontWeight(isSelected ? .semibold : .regular)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(isSelected ? Color.accentColor : Color(.systemGray5))
            )
            .foregroundStyle(isSelected ? .white : .primary)
            .onTapGesture {
                onTap()
            }
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = arrangeSubviews(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = arrangeSubviews(proposal: proposal, subviews: subviews)

        for (index, subview) in subviews.enumerated() {
            let position = result.positions[index]
            // Center each row by offsetting x position
            let rowIndex = result.rowForIndex[index]
            let rowWidth = result.rowWidths[rowIndex]
            let xOffset = (bounds.width - rowWidth) / 2

            subview.place(
                at: CGPoint(
                    x: bounds.minX + position.x + xOffset,
                    y: bounds.minY + position.y
                ),
                proposal: .unspecified
            )
        }
    }

    private func arrangeSubviews(proposal: ProposedViewSize, subviews: Subviews) -> ArrangementResult {
        let maxWidth = proposal.width ?? .infinity

        var positions: [CGPoint] = []
        var rowWidths: [CGFloat] = []
        var rowForIndex: [Int] = []
        var currentRowWidth: CGFloat = 0
        var currentRowIndex = 0
        var x: CGFloat = 0
        var y: CGFloat = 0
        var maxHeight: CGFloat = 0
        var rowMaxHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)

            if x + size.width > maxWidth && x > 0 {
                // Wrap to next row
                rowWidths.append(currentRowWidth - spacing)
                currentRowWidth = 0
                currentRowIndex += 1
                x = 0
                y += rowMaxHeight + spacing
                rowMaxHeight = 0
            }

            positions.append(CGPoint(x: x, y: y))
            rowForIndex.append(currentRowIndex)
            x += size.width + spacing
            currentRowWidth += size.width + spacing
            rowMaxHeight = max(rowMaxHeight, size.height)
            maxHeight = max(maxHeight, y + size.height)
        }

        // Add the last row's width
        if currentRowWidth > 0 {
            rowWidths.append(currentRowWidth - spacing)
        }

        return ArrangementResult(
            positions: positions,
            size: CGSize(width: maxWidth, height: maxHeight),
            rowWidths: rowWidths,
            rowForIndex: rowForIndex
        )
    }

    struct ArrangementResult {
        var positions: [CGPoint]
        var size: CGSize
        var rowWidths: [CGFloat]
        var rowForIndex: [Int]
    }
}

#Preview {
    ContentView()
}
