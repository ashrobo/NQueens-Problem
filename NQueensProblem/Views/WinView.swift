import SwiftUI

struct WinView: View {
    let boardSize: Int
    let onPlayAgain: () -> Void

    @State private var showConfetti = false
    @State private var showContent = false
    @State private var iconScale: CGFloat = 0.5
    @State private var iconRotation: Double = -30

    var body: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()
                .onTapGesture { }

            ConfettiView(isEmitting: showConfetti)
                .ignoresSafeArea()
                .allowsHitTesting(false)

            VStack(spacing: 20) {
                Image(systemName: "crown.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(.yellow)
                    .shadow(color: .orange.opacity(0.5), radius: 10)
                    .scaleEffect(iconScale)
                    .rotationEffect(.degrees(iconRotation))

                Text("Congratulations!")
                    .font(.largeTitle)
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)
                    .fontWeight(.bold)
                    .foregroundStyle(.primary)

                Text("You solved the \nN-Queens puzzle!")
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)

                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 44))
                    .foregroundStyle(.green)
                    .padding(.vertical, 8)

                Button {
                    onPlayAgain()
                } label: {
                    Text("Play Again")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .padding(.top, 8)
            }
            .padding(32)
            .frame(maxWidth: 320)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(.systemBackground))
                    .shadow(color: .black.opacity(0.3), radius: 30, y: 10)
            )
            .scaleEffect(showContent ? 1 : 0.8)
            .opacity(showContent ? 1 : 0)
            .padding()
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                showContent = true
            }

            withAnimation(.spring(response: 0.6, dampingFraction: 0.5).delay(0.2)) {
                iconScale = 1.0
                iconRotation = 0
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                showConfetti = true
            }
        }
    }
}

#Preview {
    WinView(boardSize: 8, onPlayAgain: {})
}
