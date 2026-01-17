import SwiftUI

struct SquareView: View {
    let hasQueen: Bool
    let isConflicting: Bool
    let isLightSquare: Bool
    let size: CGFloat

    var body: some View {
        ZStack {
            Rectangle()
                .fill(isLightSquare ? Color.chessLight : Color.chessMedium)

            if isConflicting {
                Rectangle()
                    .fill(Color.red.opacity(0.4))
            }

            if hasQueen {
                Image("queen")
                    .resizable()
                    .scaledToFit()
                    .padding(size * 0.1)
            }
        }
        .frame(width: size, height: size)
    }
}

#Preview {
    HStack(spacing: 0) {
        SquareView(hasQueen: false, isConflicting: false, isLightSquare: true, size: 60)
        SquareView(hasQueen: true, isConflicting: false, isLightSquare: false, size: 60)
        SquareView(hasQueen: false, isConflicting: true, isLightSquare: true, size: 60)
        SquareView(hasQueen: true, isConflicting: true, isLightSquare: false, size: 60)
    }
}
