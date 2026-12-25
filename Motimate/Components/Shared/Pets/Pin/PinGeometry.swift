import SwiftUI

enum PinGeometry {
    static let SIZE: CGFloat = 180
    static let crownBaseY: CGFloat = 57
    static let BODY = (
        x: CGFloat(24),
        y: CGFloat(48),
        w: CGFloat(132),
        h: CGFloat(120)
    )

    static let BODY_D = "M 90 48 C 112 48 127 59 135 79 C 142 96 157 109 156 130 C 155 151 130 168 90 168 C 50 168 25 151 24 130 C 23 109 38 96 45 79 C 53 59 68 48 90 48 Z"
    static let BODY_GLOBAL = svgPath(BODY_D)
    static let BODY_LOCAL = BODY_GLOBAL.applying(
        CGAffineTransform(translationX: -BODY.x, y: -BODY.y)
    )

    static let ARM_D = "M 0 0 C 8.5 -0.5 12.5 6 11.5 14 C 10.5 22.5 5 28.5 0 28.5 C -5 28.5 -10.5 22.5 -11.5 14 C -12.5 6 -8.5 -0.5 0 0 Z"
    static let ARM_PATH = svgPath(ARM_D)
    static let ARM_BOUNDS = ARM_PATH.boundingRect
    static let ARM_LOCAL = ARM_PATH.applying(
        CGAffineTransform(translationX: -ARM_BOUNDS.minX, y: -ARM_BOUNDS.minY)
    )

    static let ARM_LATTICE_D = "M -12 4 Q 2 12 14 2 M -12 13 Q 2 21 14 11 M -12 22 Q 2 29 14 20 M -5 -2 Q 3 14 1 32 M 4 -2 Q 11 12 8 30"
    static let ARM_LATTICE = svgPath(ARM_LATTICE_D).applying(
        CGAffineTransform(translationX: -ARM_BOUNDS.minX, y: -ARM_BOUNDS.minY)
    )

    static let PAW_D = "M -14 0 C -14 -5.5 -8 -8.6 0 -8.6 C 8 -8.6 14 -5.5 14 0 C 14 4.8 9 8.2 1.5 8.6 C -5.5 8.8 -11 5.8 -14 0 Z"
    static let PAW_PATH = svgPath(PAW_D)
    static let PAW_BOUNDS = PAW_PATH.boundingRect
    static let PAW_LOCAL = PAW_PATH.applying(
        CGAffineTransform(translationX: -PAW_BOUNDS.minX, y: -PAW_BOUNDS.minY)
    )

    static let PAW_LATTICE_D = "M -13 -2 Q 0 4 13 -2 M -13 4 Q 0 10 13 4 M -5 -9 Q -2 0 -3 9 M 5 -9 Q 2 0 3 9"
    static let PAW_LATTICE = svgPath(PAW_LATTICE_D).applying(
        CGAffineTransform(translationX: -PAW_BOUNDS.minX, y: -PAW_BOUNDS.minY)
    )

    static func frondPath(bend: CGFloat, w: CGFloat, h: CGFloat) -> Path {
        let d = [
            "M \(-w * 0.32) 2",
            "C \(-w * 0.6) \(-h * 0.28), \(bend * 0.28 - w * 0.46) \(-h * 0.7), \(bend) \(-h)",
            "C \(bend * 0.48 + w * 0.42) \(-h * 0.68), \(w * 0.58) \(-h * 0.28), \(w * 0.32) 2",
            "Z",
        ].joined(separator: " ")
        return svgPath(d)
    }

    static func crownPath(
        _ local: Path,
        tx: CGFloat = 0,
        ty: CGFloat = 0,
        pose: PinCrownPose
    ) -> Path {
        let offset = local.applying(CGAffineTransform(translationX: tx, y: ty))
        return offset.applying(crownTransform(pose))
    }

    static func crownStrokePath(_ d: String, pose: PinCrownPose) -> Path {
        svgPath(d).applying(crownTransform(pose))
    }

    private static func crownTransform(_ pose: PinCrownPose) -> CGAffineTransform {
        CGAffineTransform(translationX: 90, y: crownBaseY + pose.dropY)
            .scaledBy(x: 1, y: pose.scaleY)
    }

    static func rindLatticeLocalPath() -> Path {
        var p = Path()
        let origin = CGPoint(x: BODY.x, y: BODY.y)

        for value in [-72, -54, -36, -18, 0, 18, 36, 54, 72] {
            let c = CGFloat(value)
            let start = CGPoint(x: 90 + c * 0.34 - origin.x, y: 44 - origin.y)
            let control = CGPoint(x: 90 + c * 1.16 - origin.x, y: 108 - origin.y)
            let end = CGPoint(x: 90 + c * 0.34 - origin.x, y: 172 - origin.y)
            p.move(to: start)
            p.addQuadCurve(to: end, control: control)
        }

        for value in [62, 78, 94, 110, 126, 142, 157] {
            let y = CGFloat(value)
            let start = CGPoint(x: 16 - origin.x, y: y - origin.y)
            let control = CGPoint(x: 90 - origin.x, y: y + 14 - origin.y)
            let end = CGPoint(x: 164 - origin.x, y: y - origin.y)
            p.move(to: start)
            p.addQuadCurve(to: end, control: control)
        }

        return p
    }
}
