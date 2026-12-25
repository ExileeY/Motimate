import SwiftUI

struct PinFace: View {
    let mood: Mood
    var blinkScale: CGFloat = 1

    private static let SIZE: CGFloat = 180
    private static let BLINK_ANCHOR = UnitPoint(x: 0.5, y: 102.8 / 180)

    var body: some View {
        ZStack {
            shared
            face
        }
        .frame(width: Self.SIZE, height: Self.SIZE)
    }

    // MARK: - Shared

    private var shared: some View {
        ZStack {
            cheek(cx: 48, opacity: cheekOpacity)
            cheek(cx: 132, opacity: cheekOpacity)

            Ellipse()
                .fill(radialGradient([
                    GStop("#A6551E", 0),
                    GStop("#6E330E", 1),
                ], cx: 0.38, cy: 0.30, r: 0.70, side: 8.8))
                .frame(width: 8.8, height: 6.2)
                .position(x: 90, y: 111.5)

            Ellipse()
                .fill(Color(hex: "#FFD89B").opacity(0.65))
                .frame(width: 3.0, height: 1.8)
                .position(x: 88.8, y: 110.5)
        }
        .frame(width: Self.SIZE, height: Self.SIZE)
    }

    private var cheekOpacity: Double {
        switch mood {
        case .sad: return 0.36
        case .tired: return 0.44
        case .energetic, .calm: return 0.58
        }
    }

    private func cheek(cx: CGFloat, opacity: Double) -> some View {
        Ellipse()
            .fill(radialGradient([
                GStop("#F4796B", 0, 0.85),
                GStop("#F4796B", 0.75, 0.22),
                GStop("#F4796B", 1, 0),
            ], cx: 0.5, cy: 0.5, r: 0.5, side: 27))
            .frame(width: 27, height: 17)
            .opacity(opacity)
            .position(x: cx, y: 115)
    }

    // MARK: - Per-mood
    private static var CALM_BROW_COLOR = Color(hex: "#85511A")
    private static var CALM_EYES_COLOR = Color(hex: "#432418")

    private static var TIRED_BROW_COLOR = Color(hex: "#6E4215")
    private static var TIRED_EYES_COLOR = Color(hex: "#3D2117")
    private static var TIRED_EYE_CIRCLE_COLOR = Color(hex: "#6A2816")

    private static var MOUTH_COLOR = Color(hex: "#6E2216")    

    @ViewBuilder
    private var face: some View {
        switch mood {
        case .energetic:
            ZStack {
                arc(
                    dx: 55,
                    dy: 86,
                    d: "q 11 -6 22 -1.5",
                    color: Self.CALM_BROW_COLOR,
                    lineWidth: 4.4
                )
                arc(
                    dx: 103,
                    dy: 84.5,
                    d: "q 11 -4.5 22 1.5",
                    color: Self.CALM_BROW_COLOR,
                    lineWidth: 4.4
                )

                ZStack {
                    PinEye(
                        cx: 67,
                        cy: 102,
                        convergeDX: 1.4
                    )
                    PinEye(
                        cx: 113,
                        cy: 102,
                        convergeDX: -1.4
                    )
                }
                .frame(width: Self.SIZE, height: Self.SIZE)
                .scaleEffect(x: 1, y: blinkScale, anchor: Self.BLINK_ANCHOR)

                energeticMouth
            }
            .frame(width: Self.SIZE, height: Self.SIZE)

        case .calm:
            ZStack {
                arc(
                    dx: 56,
                    dy: 89,
                    d: "q 10.5 -4 21 -0.5",
                    color: Self.CALM_BROW_COLOR,
                    lineWidth: 4
                )
                arc(
                    dx: 103,
                    dy: 88.5,
                    d: "q 10.5 -3.5 21 0.5",
                    color: Self.CALM_BROW_COLOR,
                    lineWidth: 4
                )

                arc(
                    dx: 57.5,
                    dy: 105, d: "q 9.5 -11 19 0",
                    color: Self.CALM_EYES_COLOR,
                    lineWidth: 3.3
                )
                arc(
                    dx: 103.5,
                    dy: 105, d: "q 9.5 -11 19 0",
                    color: Self.CALM_EYES_COLOR,
                    lineWidth: 3.3
                )

                arc(
                    dx: 80,
                    dy: 121.5,
                    d: "q 10 9 20 0",
                    color: Self.MOUTH_COLOR,
                    lineWidth: 3.1
                )
            }
            .frame(width: Self.SIZE, height: Self.SIZE)

        case .tired:
            ZStack {
                arc(
                    dx: 56,
                    dy: 93.5,
                    d: "q 10.5 -2 20.5 -4",
                    color: Self.TIRED_BROW_COLOR,
                    lineWidth: 4.2
                )
                arc(
                    dx: 103.5,
                    dy: 89.5,
                    d: "q 10 2 20.5 4",
                    color: Self.TIRED_BROW_COLOR,
                    lineWidth: 4.2
                )

                arc(
                    dx: 57.5,
                    dy: 103,
                    d: "q 9.5 8.5 19 0",
                    color: Self.TIRED_EYES_COLOR,
                    lineWidth: 3.1
                )
                arc(
                    dx: 103.5,
                    dy: 103,
                    d: "q 9.5 8.5 19 0",
                    color: Self.TIRED_EYES_COLOR,
                    lineWidth: 3.1
                )
                arc(
                    dx: 57.5,
                    dy: 103.5,
                    d: "l -3 2",
                    color: Self.TIRED_EYES_COLOR,
                    lineWidth: 2.4
                )
                arc(
                    dx: 122.5,
                    dy: 103.5,
                    d: "l 3 2",
                    color: Self.TIRED_EYES_COLOR,
                    lineWidth: 2.4
                )

                arc(
                    dx: 59,
                    dy: 111.5,
                    d: "q 8 4 16 0",
                    color: Self.TIRED_EYE_CIRCLE_COLOR,
                    lineWidth: 2.8,
                    opacity: 0.24
                )
                arc(
                    dx: 105,
                    dy: 111.5,
                    d: "q 8 4 16 0",
                    color: Self.TIRED_EYE_CIRCLE_COLOR,
                    lineWidth: 2.8,
                    opacity: 0.24
                )

                Ellipse()
                    .fill(Color(hex: "#5C2614").opacity(0.76))
                    .frame(width: 10.4, height: 7.2)
                    .position(x: 90, y: 123.5)
            }
            .frame(width: Self.SIZE, height: Self.SIZE)

        case .sad:
            ZStack {
                arc(
                    dx: 55,
                    dy: 92.5,
                    d: "q 11 -3 21 -9",
                    color: Self.TIRED_BROW_COLOR,
                    lineWidth: 4.3
                )
                arc(
                    dx: 104,
                    dy: 83.5,
                    d: "q 10 6 21 9",
                    color: Self.TIRED_BROW_COLOR,
                    lineWidth: 4.3
                )

                PinEye(
                    cx: 67,
                    cy: 104,
                    convergeDX: 1.4,
                    watery: true
                )
                PinEye(
                    cx: 113,
                    cy: 104,
                    convergeDX: -1.4,
                    watery: true
                )

                arc(
                    dx: 81.5,
                    dy: 126.5,
                    d: "q 8.5 -7 17 0",
                    color: Self.MOUTH_COLOR,
                    lineWidth: 3
                )
            }
            .frame(width: Self.SIZE, height: Self.SIZE)
        }
    }

    // MARK: - Helpers

    private func arc(
        dx: CGFloat,
        dy: CGFloat,
        d: String,
        color: Color,
        lineWidth: CGFloat,
        opacity: Double = 1
    ) -> Arc {
        Arc(
            ox: 0,
            oy: 0,
            dx: dx,
            dy: dy,
            d: d,
            color: color,
            lineWidth: lineWidth,
            opacity: opacity
        )
    }

    private var energeticMouth: some View {
        let mouth = svgPath(
            "M 76 119.5 Q 90 121 104 119.5 L 104 123.5 A 14 13.5 0 0 1 76 123.5 Z"
        )

        return ZStack {
            mouth.fill(Color(hex: "#6D1E13"))

            ZStack {
                Ellipse()
                    .fill(Color(hex: "#F48A7E"))
                    .frame(width: 21, height: 15)
                    .position(x: 90, y: 133.5)

                Ellipse()
                    .fill(Color(hex: "#FFA89E").opacity(0.45))
                    .frame(width: 14, height: 8)
                    .position(x: 90, y: 132)

                arc(
                    dx: 74,
                    dy: 120.5,
                    d: "q 16 1.5 32 0",
                    color: Color(hex: "#2D0B06"),
                    lineWidth: 2.6,
                    opacity: 0.42
                )
            }
            .frame(width: Self.SIZE, height: Self.SIZE)
            .mask(mouth.fill(Color.white))
        }
    }
}
