import SwiftUI

struct PinCrownPose: Hashable {
    let splay: CGFloat
    let scaleY: CGFloat
    let dropY: CGFloat
}

struct PinArmPose {
    let y: CGFloat
    let leftDeg: Double
    let rightDeg: Double
}

struct PinMicroValues {
    let crownRotation: Double
    let crownScaleY: CGFloat
    let leftArmDegrees: Double
    let rightArmDegrees: Double
    let blinkScaleY: CGFloat
}

struct PinMotionRange<Value> {
    let from: Value
    let to: Value
}

struct PinMotionSpec {
    let crown: PinCrownPose
    let arms: PinArmPose
    let durationMs: Double
    let crownRotation: PinMotionRange<Double>
    let crownScaleY: PinMotionRange<CGFloat>
    /// Range for the left arm delta; the right arm mirrors it (`right = -left`).
    let armSwing: PinMotionRange<Double>
    let blinks: Bool
}

enum PinMotion {
    private static let specs: [Mood: PinMotionSpec] = [
        .energetic: PinMotionSpec(
            crown: PinCrownPose(splay: 0.92, scaleY: 1.04, dropY: 0),
            arms: PinArmPose(y: 112, leftDeg: 56, rightDeg: -56),
            durationMs: 3_300,
            crownRotation: PinMotionRange(from: -1.8, to: 2.2),
            crownScaleY: PinMotionRange(from: 0.98, to: 1.04),
            armSwing: PinMotionRange(from: 0, to: 10),
            blinks: true
        ),
        .calm: PinMotionSpec(
            crown: PinCrownPose(splay: 1.00, scaleY: 1.00, dropY: 0.5),
            arms: PinArmPose(y: 118, leftDeg: 28, rightDeg: -28),
            durationMs: 5_500,
            crownRotation: PinMotionRange(from: -2.4, to: 2.4),
            crownScaleY: PinMotionRange(from: 1, to: 1),
            armSwing: PinMotionRange(from: -2, to: 3),
            blinks: false
        ),
        .tired: PinMotionSpec(
            crown: PinCrownPose(splay: 1.14, scaleY: 0.90, dropY: 2.5),
            arms: PinArmPose(y: 124, leftDeg: 10, rightDeg: -10),
            durationMs: 6_400,
            crownRotation: PinMotionRange(from: -0.8, to: 0.6),
            crownScaleY: PinMotionRange(from: 1, to: 0.97),
            armSwing: PinMotionRange(from: 0, to: 0),
            blinks: false
        ),
        .sad: PinMotionSpec(
            crown: PinCrownPose(splay: 1.28, scaleY: 0.80, dropY: 4.5),
            arms: PinArmPose(y: 122, leftDeg: 16, rightDeg: -16),
            durationMs: 4_600,
            crownRotation: PinMotionRange(from: 0, to: 0),
            crownScaleY: PinMotionRange(from: 1, to: 0.965),
            armSwing: PinMotionRange(from: 0, to: 0),
            blinks: false
        ),
    ]

    private static func spec(for mood: Mood) -> PinMotionSpec {
        guard let spec = specs[mood] else {
            preconditionFailure("Missing PinMotionSpec for mood: \(mood)")
        }
        return spec
    }

    static func crownPose(for mood: Mood) -> PinCrownPose {
        spec(for: mood).crown
    }

    static func armPose(for mood: Mood) -> PinArmPose {
        spec(for: mood).arms
    }

    static func microMotion(for mood: Mood, elapsedMs: Double) -> PinMicroValues {
        let spec = spec(for: mood)
        let progress = LoopTiming.progress(
            elapsedMs: elapsedMs,
            durationMs: spec.durationMs,
            mode: .pingPong
        )

        let armSwing = interpolate(spec.armSwing, progress)

        return PinMicroValues(
            crownRotation: interpolate(spec.crownRotation, progress),
            crownScaleY: interpolate(spec.crownScaleY, CGFloat(progress)),
            leftArmDegrees: armSwing,
            rightArmDegrees: -armSwing,
            blinkScaleY: spec.blinks ? blinkScale(elapsedMs: elapsedMs) : 1
        )
    }

    static func crownDurationMs(for mood: Mood) -> Double {
        spec(for: mood).durationMs
    }

    private static func interpolate(
        _ range: PinMotionRange<Double>,
        _ progress: Double
    ) -> Double {
        range.from + (range.to - range.from) * progress
    }

    private static func interpolate(
        _ range: PinMotionRange<CGFloat>,
        _ progress: CGFloat
    ) -> CGFloat {
        MathUtils.linearInterpolate(range.from, range.to, progress)
    }

    /// Natural periodic blink: 4.6s cycle, closing around 94% and reopening by 97%.
    static func blinkScale(elapsedMs: Double) -> CGFloat {
        let blinkCycleMs = 4_600.0
        let cycleProgress = elapsedMs.truncatingRemainder(dividingBy: blinkCycleMs) / blinkCycleMs

        let blinkStartsAt = 0.91
        let blinkFullyClosedAt = 0.94
        let blinkFullyOpenAt = 0.97
        let closedScale = 0.08
        let scaleRange = 1 - closedScale

        if cycleProgress <= blinkStartsAt { return 1 }
        if cycleProgress < blinkFullyClosedAt {
            let closingProgress = (cycleProgress - blinkStartsAt) / (blinkFullyClosedAt - blinkStartsAt)
            return CGFloat(1 - closingProgress * scaleRange)
        }
        if cycleProgress < blinkFullyOpenAt {
            let reopeningProgress = (cycleProgress - blinkFullyClosedAt) / (blinkFullyOpenAt - blinkFullyClosedAt)
            return CGFloat(closedScale + reopeningProgress * scaleRange)
        }
        return 1
    }
}
