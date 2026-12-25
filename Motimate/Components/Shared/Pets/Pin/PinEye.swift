import SwiftUI

struct PinEye: View {
    let cx: CGFloat
    let cy: CGFloat
    let convergeDX: CGFloat
    var watery: Bool = false

    private static let SIZE: CGFloat = 180

    var body: some View {
        let scleraRX: CGFloat = 10.6
        let scleraRY: CGFloat = 12.6
        let irisRX: CGFloat = 7.5
        let irisRY: CGFloat = 8.8
        let icx = cx + convergeDX
        let icy = cy + 1.4
        let primaryRadius: CGFloat = watery ? 2.9 : 2.5
        let secondaryRadius: CGFloat = watery ? 1.6 : 1.15

        ZStack {
            // Upper socket rim
            Ellipse()
                .fill(Color(hex: "#B86618").opacity(0.18))
                .frame(
                    width: (scleraRX + 0.4) * 2,
                    height: (scleraRY + 0.4) * 2
                )
                .position(x: cx, y: cy - 0.6)

            // Sclera (cream)
            Ellipse()
                .fill(Color(hex: "#FFF9F0"))
                .frame(width: scleraRX * 2, height: scleraRY * 2)
                .position(x: cx, y: cy)

            // Iris (espresso-amber)
            Ellipse()
                .fill(radialGradient([
                    GStop("#7D3B1E", 0),
                    GStop("#471F10", 0.65),
                    GStop("#2B1108", 1),
                ], cx: 0.38, cy: 0.30, r: 0.72, side: irisRX * 2))
                .frame(width: irisRX * 2, height: irisRY * 2)
                .position(x: icx, y: icy)

            // Primary catchlight (slightly larger for pleading Sad eyes)
            Circle()
                .fill(Color.white)
                .frame(width: primaryRadius * 2, height: primaryRadius * 2)
                .position(x: icx - 2.3, y: icy - 2.9)

            // Secondary micro-sparkle for life
            Circle()
                .fill(Color.white.opacity(0.9))
                .frame(width: secondaryRadius * 2, height: secondaryRadius * 2)
                .position(x: icx + 2.6, y: icy + 3.0)
        }
        .frame(width: Self.SIZE, height: Self.SIZE)
    }
}
