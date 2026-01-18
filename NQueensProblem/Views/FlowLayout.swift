import SwiftUI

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
