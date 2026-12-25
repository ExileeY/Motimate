import SwiftUI

struct PinFruit: View {
    var body: some View {
        let B = PinGeometry.BODY
        let shape = PinGeometry.BODY_LOCAL

        return ZStack {
            shape.fill(PinStyles.fruitBase)
            shape.fill(PinStyles.fruitBottomShade)
            shape.fill(PinStyles.fruitTopGloss)

            ZStack {
                Ellipse()
                    .fill(PinStyles.fruitSpotWarm)
                    .frame(width: 60, height: 44)
                    .position(x: 32, y: 86)

                Ellipse()
                    .fill(PinStyles.fruitSpotLight)
                    .frame(width: 48, height: 40)
                    .position(x: 102, y: 38)

                PinGeometry.rindLatticeLocalPath()
                    .stroke(
                        PinStyles.fruitRindLattice,
                        style: StrokeStyle(lineWidth: 1.25, lineCap: .round)
                    )

                Ellipse()
                    .fill(PinStyles.fruitInnerGlow)
                    .frame(width: 96, height: 80)
                    .position(x: 66, y: 62)

                shape.fill(PinStyles.fruitSideShade)

                Ellipse()
                    .fill(PinStyles.fruitStemDimple)
                    .frame(width: 54, height: 17)
                    .position(x: 66, y: 5)

                Ellipse()
                    .fill(PinStyles.fruitHighlight)
                    .frame(width: 44, height: 24)
                    .rotationEffect(.degrees(-22))
                    .position(x: 29, y: 29)

                Ellipse()
                    .fill(PinStyles.fruitGlint)
                    .frame(width: 4.4, height: 3.0)
                    .rotationEffect(.degrees(-28))
                    .position(x: 18, y: 46)
            }
            .frame(width: B.w, height: B.h)
            .clipShape(shape)
        }
        .frame(width: B.w, height: B.h)
        .position(x: B.x + B.w / 2, y: B.y + B.h / 2)
    }
}
