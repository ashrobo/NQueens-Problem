import SwiftUI

struct SquareView: View {
    let hasPeice: Bool
    let icon: String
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

            if hasPeice {
                Image(icon)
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
        SquareView(hasPeice: false, icon: "queen", isConflicting: false, isLightSquare: true, size: 60)
        SquareView(hasPeice: true, icon: "queen", isConflicting: false, isLightSquare: false, size: 60)
//        SquareView(hasPeice: false, isConflicting: true, isLightSquare: true, size: 60)
//        SquareView(hasPeice: true, isConflicting: true, isLightSquare: false, size: 60)
    }
}
