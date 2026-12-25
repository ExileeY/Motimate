import SwiftUI

struct PinCrown: View {
    enum Layer: Hashable {
        case back
        case front
    }

    let layer: Layer
    let pose: PinCrownPose
    let micro: PinMicroValues

    private static let SIZE: CGFloat = PinGeometry.SIZE

    private var anchor: UnitPoint {
        UnitPoint(
            x: 0.5,
            y: (PinGeometry.crownBaseY + pose.dropY) / PinGeometry.SIZE
        )
    }

    var body: some View {
        EquatableView(content: PinCrownLeaves(layer: layer, pose: pose))
            .frame(width: Self.SIZE, height: Self.SIZE)
            .rotationEffect(.degrees(micro.crownRotation), anchor: anchor)
            .scaleEffect(x: 1, y: micro.crownScaleY, anchor: anchor)
    }
}

private struct PinCrownLeaves: View, Equatable {
    let layer: PinCrown.Layer
    let pose: PinCrownPose

    static func == (lhs: PinCrownLeaves, rhs: PinCrownLeaves) -> Bool {
        lhs.layer == rhs.layer && lhs.pose == rhs.pose
    }

    var body: some View {
        let elements = PinCrownGeometry.elements(for: layer, pose: pose)

        return ZStack {
            ForEach(elements.indices, id: \.self) { index in
                elementView(elements[index])
            }
        }
        .frame(width: PinGeometry.SIZE, height: PinGeometry.SIZE)
    }

    @ViewBuilder
    private func elementView(_ element: PinCrownGeometry.Element) -> some View {
        switch element {
        case .fill(let path, let kind):
            switch kind {
            case .back:
                BBoxPath(path: path, style: PinStyles.crownBack)
            case .flank:
                BBoxPath(path: path, style: PinStyles.crownFront)
            case .baby:
                BBoxPath(path: path, style: PinStyles.crownBaby)
            case .hero:
                BBoxPath(path: path, style: PinStyles.crownHero)
            }
        case .stroke(let path, let width, let color):
            path.stroke(color, style: StrokeStyle(lineWidth: width, lineCap: .round))
        }
    }
}

private enum PinCrownGeometry {
    enum FillKind {
        case back
        case flank
        case baby
        case hero
    }

    enum Element {
        case fill(Path, FillKind)
        case stroke(Path, width: CGFloat, color: Color)
    }

    private struct Key: Hashable {
        let layer: PinCrown.Layer
        let pose: PinCrownPose
    }

    /// Crown paths only depend on the pose, so build them once for every mood.
    private static let cache: [Key: [Element]] = {
        var cache: [Key: [Element]] = [:]
        for mood in Mood.allCases {
            let pose = PinMotion.crownPose(for: mood)
            for layer in [PinCrown.Layer.back, .front] {
                cache[Key(layer: layer, pose: pose)] = buildElements(for: layer, pose: pose)
            }
        }
        return cache
    }()

    static func elements(for layer: PinCrown.Layer, pose: PinCrownPose) -> [Element] {
        if let cached = cache[Key(layer: layer, pose: pose)] {
            return cached
        }
        return buildElements(for: layer, pose: pose)
    }

    private static func buildElements(for layer: PinCrown.Layer, pose: PinCrownPose) -> [Element] {
        switch layer {
        case .back:
            return backFronds(pose: pose).map {
                .fill($0.path(pose: pose), .back)
            }
        case .front:
            let s = pose.splay
            let flanks = [
                PinFrond(bend: -15 * s, w: 17, h: 43, tx: -2),
                PinFrond(bend: 15 * s, w: 17, h: 44, tx: 2),
            ]
            let babies = [
                PinFrond(bend: -7 * s, w: 11, h: 24, tx: -5, ty: 1),
                PinFrond(bend: 8 * s, w: 11, h: 25, tx: 5, ty: 1),
            ]
            let hero = PinFrond(bend: 4 * s, w: 18.5, h: 53)

            var elements: [Element] = []

            elements.append(.fill(flanks[0].path(pose: pose), .flank))
            elements.append(highlight(
                "M -2 -3 Q \(-2 - 7 * s) -20 \(-2 - 12 * s) -36",
                width: 1.3,
                color: PinStyles.crownFlankHighlight,
                pose: pose
            ))

            elements.append(.fill(flanks[1].path(pose: pose), .flank))
            elements.append(highlight(
                "M 2 -3 Q \(2 + 7 * s) -20 \(2 + 12 * s) -37",
                width: 1.3,
                color: PinStyles.crownFlankHighlight,
                pose: pose
            ))

            for baby in babies {
                elements.append(.fill(baby.path(pose: pose), .baby))
            }

            elements.append(.fill(hero.path(pose: pose), .hero))
            elements.append(highlight(
                "M 0 -3 Q \(2 * s) -26 \(3 * s) -44",
                width: 1.4,
                color: PinStyles.crownHeroHighlight,
                pose: pose
            ))

            return elements
        }
    }

    private static func backFronds(pose: PinCrownPose) -> [PinFrond] {
        let s = pose.splay
        return [
            PinFrond(bend: -40 * s, w: 15, h: 26, tx: -4, ty: 1),
            PinFrond(bend: 40 * s, w: 15, h: 25, tx: 4, ty: 1),
            PinFrond(bend: -24 * s, w: 17, h: 42, tx: -2, ty: 0),
            PinFrond(bend: 24 * s, w: 17, h: 41, tx: 2, ty: 0),
            PinFrond(bend: -5 * s, w: 15, h: 47, tx: -1, ty: -1),
        ]
    }

    private static func highlight(
        _ d: String,
        width: CGFloat,
        color: Color,
        pose: PinCrownPose
    ) -> Element {
        .stroke(
            PinGeometry.crownStrokePath(d, pose: pose),
            width: width,
            color: color
        )
    }
}

private struct PinFrond {
    let bend: CGFloat
    let w: CGFloat
    let h: CGFloat
    var tx: CGFloat = 0
    var ty: CGFloat = 0

    func path(pose: PinCrownPose) -> Path {
        PinGeometry.crownPath(
            PinGeometry.frondPath(bend: bend, w: w, h: h),
            tx: tx,
            ty: ty,
            pose: pose
        )
    }
}
