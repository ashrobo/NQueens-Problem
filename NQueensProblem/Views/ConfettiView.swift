import SwiftUI
import UIKit

struct ConfettiView: UIViewRepresentable {
    var isEmitting: Bool

    func makeUIView(context: Context) -> ConfettiUIView {
        ConfettiUIView()
    }

    func updateUIView(_ uiView: ConfettiUIView, context: Context) {
        if isEmitting {
            uiView.startConfetti()
        } else {
            uiView.stopConfetti()
        }
    }
}

class ConfettiUIView: UIView {
    private var emitterLayer: CAEmitterLayer?

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupEmitter()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupEmitter()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        emitterLayer?.frame = bounds
        emitterLayer?.emitterPosition = CGPoint(x: bounds.midX, y: -10)
        emitterLayer?.emitterSize = CGSize(width: bounds.width, height: 1)
    }

    private func setupEmitter() {
        let emitter = CAEmitterLayer()
        emitter.emitterShape = .line
        emitter.emitterCells = createConfettiCells()
        emitter.birthRate = 0

        layer.addSublayer(emitter)
        self.emitterLayer = emitter
    }

    private func createConfettiCells() -> [CAEmitterCell] {
        let colors: [UIColor] = [
            .systemRed,
            .systemBlue,
            .systemGreen,
            .systemYellow,
            .systemOrange,
            .systemPurple,
            .systemPink,
            .systemCyan
        ]

        return colors.map { color in
            let cell = CAEmitterCell()

            cell.birthRate = 8
            cell.lifetime = 8
            cell.velocity = 200
            cell.velocityRange = 50
            cell.emissionLongitude = .pi
            cell.emissionRange = .pi / 4
            cell.spin = 3
            cell.spinRange = 6
            cell.scale = 0.4
            cell.scaleRange = 0.2
            cell.scaleSpeed = -0.05
            cell.alphaSpeed = -0.1
            cell.yAcceleration = 150

            cell.contents = createConfettiImage(color: color)?.cgImage

            return cell
        }
    }

    private func createConfettiImage(color: UIColor) -> UIImage? {
        let size = CGSize(width: 12, height: 12)
        let renderer = UIGraphicsImageRenderer(size: size)

        return renderer.image { context in
            color.setFill()

            // Randomly create different shapes
            let shapeType = Int.random(in: 0...2)

            switch shapeType {
            case 0:
                // Rectangle
                let rect = CGRect(x: 2, y: 0, width: 8, height: 12)
                context.fill(rect)
            case 1:
                // Circle
                let rect = CGRect(x: 0, y: 0, width: 12, height: 12)
                context.cgContext.fillEllipse(in: rect)
            default:
                // Square
                let rect = CGRect(x: 1, y: 1, width: 10, height: 10)
                context.fill(rect)
            }
        }
    }

    func startConfetti() {
        emitterLayer?.birthRate = 1

        // Stop emitting after a delay but let existing particles finish
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [weak self] in
            self?.emitterLayer?.birthRate = 0
        }
    }

    func stopConfetti() {
        emitterLayer?.birthRate = 0
    }
}

#Preview {
    ZStack {
        Color.black.opacity(0.3)
        ConfettiView(isEmitting: true)
    }
}
