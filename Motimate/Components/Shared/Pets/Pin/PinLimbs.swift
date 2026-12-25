import SwiftUI

struct PinArms: View {
    let mood: Mood
    let micro: PinMicroValues

    var body: some View {
        let pose = PinMotion.armPose(for: mood)

        return ZStack {
            arm(
                degrees: pose.leftDeg,
                x: 25,
                y: pose.y,
                microRotation: micro.leftArmDegrees,
                pivot: CGPoint(x: 36, y: 104)
            )
            arm(
                degrees: pose.rightDeg,
                x: 155,
                y: pose.y,
                microRotation: micro.rightArmDegrees,
                pivot: CGPoint(x: 144, y: 104)
            )
        }
        .frame(width: PinGeometry.SIZE, height: PinGeometry.SIZE)
    }

    private func arm(
        degrees: Double,
        x: CGFloat,
        y: CGFloat,
        microRotation: Double,
        pivot: CGPoint
    ) -> some View {
        let bounds = PinGeometry.ARM_BOUNDS
        let anchor = UnitPoint(
            x: -bounds.minX / bounds.width,
            y: -bounds.minY / bounds.height
        )

        return ZStack {
            PinArmArt()
                .scaleEffect(0.88, anchor: anchor)
                .rotationEffect(.degrees(degrees), anchor: anchor)
                .position(x: x + bounds.midX, y: y + bounds.midY)
        }
        .frame(width: PinGeometry.SIZE, height: PinGeometry.SIZE)
        .rotationEffect(
            .degrees(microRotation),
            anchor: UnitPoint(
                x: pivot.x / PinGeometry.SIZE,
                y: pivot.y / PinGeometry.SIZE
            )
        )
    }
}

private struct PinArmArt: View {
    var body: some View {
        let bounds = PinGeometry.ARM_BOUNDS
        let shape = PinGeometry.ARM_LOCAL

        ZStack {
            shape.fill(PinStyles.armBase(side: bounds.width))

            ZStack {
                shape.fill(PinStyles.rindShade(side: bounds.width))

                PinGeometry.ARM_LATTICE
                    .stroke(
                        PinStyles.armLattice,
                        style: StrokeStyle(lineWidth: 1, lineCap: .round)
                    )

                Ellipse()
                    .fill(PinStyles.armHighlight)
                    .frame(width: 9, height: 16)
                    .rotationEffect(.degrees(-10))
                    .position(
                        x: -3 - bounds.minX,
                        y: 9 - bounds.minY
                    )

                Circle()
                    .fill(PinStyles.armPoreLarge)
                    .frame(width: 2.8, height: 2.8)
                    .position(
                        x: 3 - bounds.minX,
                        y: 16 - bounds.minY
                    )

                Circle()
                    .fill(PinStyles.armPoreSmall)
                    .frame(width: 2.4, height: 2.4)
                    .position(
                        x: -2 - bounds.minX,
                        y: 22 - bounds.minY
                    )
            }
            .frame(width: bounds.width, height: bounds.height)
            .clipShape(shape)
        }
        .frame(width: bounds.width, height: bounds.height)
    }
}

struct PinPaws: View {
    var body: some View {
        ZStack {
            paw(cx: 69)
            paw(cx: 111)
        }
        .frame(width: PinGeometry.SIZE, height: PinGeometry.SIZE)
    }

    private func paw(cx: CGFloat) -> some View {
        let bounds = PinGeometry.PAW_BOUNDS
        return ZStack {
            Ellipse()
                .fill(PinStyles.pawShadow)
                .frame(width: 31, height: 13.6)
                .position(x: cx, y: 164.8)

            PinPawArt()
                .position(x: cx + bounds.midX, y: 165 + bounds.midY)
        }
        .frame(width: PinGeometry.SIZE, height: PinGeometry.SIZE)
    }
}

private struct PinPawArt: View {
    var body: some View {
        let bounds = PinGeometry.PAW_BOUNDS
        let shape = PinGeometry.PAW_LOCAL

        ZStack {
            shape.fill(PinStyles.pawBase(side: bounds.width))

            ZStack {
                shape.fill(PinStyles.rindShade(side: bounds.width))
                    .opacity(0.8)

                PinGeometry.PAW_LATTICE
                    .stroke(
                        PinStyles.pawLattice,
                        style: StrokeStyle(lineWidth: 1, lineCap: .round)
                    )

                Ellipse()
                    .fill(PinStyles.pawHighlight)
                    .frame(width: 11, height: 4.4)
                    .position(
                        x: -4 - bounds.minX,
                        y: -2.6 - bounds.minY
                    )

                Circle()
                    .fill(PinStyles.pawPore)
                    .frame(width: 2.4, height: 2.4)
                    .position(
                        x: 4 - bounds.minX,
                        y: 1.5 - bounds.minY
                    )
            }
            .frame(width: bounds.width, height: bounds.height)
            .clipShape(shape)

            svgPath("M -3.5 5.2 Q -3.5 2.5 -3.5 2.5 M 3.5 5.2 Q 3.5 2.5 3.5 2.5")
                .applying(CGAffineTransform(translationX: -bounds.minX, y: -bounds.minY))
                .stroke(
                    PinStyles.pawToeLine,
                    style: StrokeStyle(lineWidth: 1.2, lineCap: .round)
                )
        }
        .frame(width: bounds.width, height: bounds.height)
    }
}
