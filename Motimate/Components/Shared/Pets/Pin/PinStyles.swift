import SwiftUI

/// Named gradients and tint constants lifted verbatim from the Pin design study.
enum PinStyles {
    // MARK: - Crown

    static let crownBack = verticalLinearGradient([
        GStop("#6FA437", 0),
        GStop("#335B18", 1),
    ])

    static let crownFront = linearGradient([
        GStop("#9CC953", 0),
        GStop("#63962F", 0.54),
        GStop("#4A7B22", 1),
    ], x1: 0.2, y1: 0, x2: 0.5, y2: 1)

    static let crownBaby = linearGradient([
        GStop("#A9D45B", 0),
        GStop("#4C7E24", 1),
    ], x1: 0.2, y1: 0, x2: 0.5, y2: 1)

    static let crownHero = linearGradient([
        GStop("#B9DB6F", 0),
        GStop("#6D9F37", 0.52),
        GStop("#5A8C2C", 1),
    ], x1: 0.3, y1: 0, x2: 0.5, y2: 1)

    static let crownFlankHighlight = Color(hex: "#DCF49C").opacity(0.36)
    static let crownHeroHighlight = Color(hex: "#E5F9AF").opacity(0.44)

    // MARK: - Fruit

    static let fruitBase = radialGradient([
        GStop("#FFE58E", 0),
        GStop("#F7BF45", 0.48),
        GStop("#DE8E1E", 1),
    ], cx: 0.38, cy: 0.20, r: 1.10, side: PinGeometry.BODY.w)

    static let fruitBottomShade = radialGradient([
        GStop("#9A500D", 0.42, 0),
        GStop("#9A500D", 1, 0.40),
    ], cx: 0.56, cy: 1, r: 0.76, side: PinGeometry.BODY.w)

    static let fruitTopGloss = radialGradient([
        GStop("#FFF4CC", 0, 0.55),
        GStop("#FFF4CC", 1, 0),
    ], cx: 0.42, cy: 0, r: 0.56, side: PinGeometry.BODY.w)

    static let fruitSpotWarm = radialGradient([
        GStop("#EA9D28", 0, 0.22),
        GStop("#EA9D28", 1, 0),
    ], cx: 0.5, cy: 0.5, r: 0.5, side: 60)

    static let fruitSpotLight = radialGradient([
        GStop("#FFF0B0", 0, 0.22),
        GStop("#FFF0B0", 1, 0),
    ], cx: 0.5, cy: 0.5, r: 0.5, side: 48)

    static let fruitRindLattice = Color(hex: "#A85A0E").opacity(0.11)

    static let fruitInnerGlow = radialGradient([
        GStop("#FFE699", 0, 0.44),
        GStop("#FFE699", 0.62, 0.14),
        GStop("#FFE699", 1, 0),
    ], cx: 0.5, cy: 0.46, r: 0.54, side: 96)

    static let fruitSideShade = linearGradient([
        GStop("#9C530D", 0, 0.22),
        GStop("#9C530D", 0.16, 0),
        GStop("#9C530D", 0.84, 0),
        GStop("#9C530D", 1, 0.16),
    ], x1: 0, y1: 0, x2: 1, y2: 0)

    static let fruitStemDimple = radialGradient([
        GStop("#7D3F09", 0, 0.46),
        GStop("#7D3F09", 0.80, 0),
    ], cx: 0.5, cy: 0.10, r: 0.90, side: 54)

    static let fruitHighlight = radialGradient([
        GStop("#FFF6D6", 0, 0.42),
        GStop("#FFF6D6", 0.75, 0),
    ], cx: 0.42, cy: 0.35, r: 0.62, side: 44)

    static let fruitGlint = Color(hex: "#FFFBE8").opacity(0.45)

    /// Shared rind shading used by the fruit body, arms and paws.
    static func rindShade(side: CGFloat) -> RadialGradient {
        radialGradient([
            GStop("#9A500D", 0.42, 0),
            GStop("#9A500D", 1, 0.40),
        ], cx: 0.56, cy: 1, r: 0.76, side: side)
    }

    // MARK: - Arms

    static func armBase(side: CGFloat) -> RadialGradient {
        radialGradient([
            GStop("#FFE58E", 0),
            GStop("#F7BF45", 0.55),
            GStop("#D98A1D", 1),
        ], cx: 0.40, cy: 0.25, r: 0.85, side: side)
    }

    static let armLattice = Color(hex: "#A85A0E").opacity(0.13)
    static let armHighlight = Color(hex: "#FFF4C6").opacity(0.22)
    static let armPoreLarge = Color(hex: "#995410").opacity(0.20)
    static let armPoreSmall = Color(hex: "#995410").opacity(0.17)

    // MARK: - Paws

    static func pawBase(side: CGFloat) -> RadialGradient {
        radialGradient([
            GStop("#FFE58E", 0),
            GStop("#F5BC40", 0.55),
            GStop("#D2841C", 1),
        ], cx: 0.48, cy: 0.25, r: 0.80, side: side)
    }

    static let pawLattice = Color(hex: "#A85A0E").opacity(0.13)
    static let pawHighlight = Color(hex: "#FFF4C6").opacity(0.24)
    static let pawPore = Color(hex: "#995410").opacity(0.17)
    static let pawToeLine = Color(hex: "#AE5F10").opacity(0.30)
    static let pawShadow = Color(hex: "#8C470A").opacity(0.18)
}
