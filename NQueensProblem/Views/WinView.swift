import SwiftUI

struct WinView: View {
    let boardSize: Int
    let onPlayAgain: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Text("Congratulations!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(.primary)

                Text("You solved the \(boardSize)-Queens puzzle!")
                    .font(.title2)
                    .foregroundStyle(.secondary)

                Button("Play Again") {
                    onPlayAgain()
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
            }
            .padding(40)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(.systemBackground))
                    .shadow(radius: 20)
            )
            .padding()
        }
    }
}

#Preview {
    WinView(boardSize: 8, onPlayAgain: {})
}
