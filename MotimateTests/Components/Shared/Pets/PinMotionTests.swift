import XCTest
@testable import Motimate

final class PinMotionTests: XCTestCase {
    func testCrownPosesPerMood() {
        let energetic = PinMotion.crownPose(for: .energetic)
        XCTAssertEqual(energetic.splay, 0.92, accuracy: 0.0001)
        XCTAssertEqual(energetic.scaleY, 1.04, accuracy: 0.0001)
        XCTAssertEqual(energetic.dropY, 0, accuracy: 0.0001)

        let calm = PinMotion.crownPose(for: .calm)
        XCTAssertEqual(calm.splay, 1.00, accuracy: 0.0001)
        XCTAssertEqual(calm.scaleY, 1.00, accuracy: 0.0001)
        XCTAssertEqual(calm.dropY, 0.5, accuracy: 0.0001)

        let tired = PinMotion.crownPose(for: .tired)
        XCTAssertEqual(tired.splay, 1.14, accuracy: 0.0001)
        XCTAssertEqual(tired.scaleY, 0.90, accuracy: 0.0001)
        XCTAssertEqual(tired.dropY, 2.5, accuracy: 0.0001)

        let sad = PinMotion.crownPose(for: .sad)
        XCTAssertEqual(sad.splay, 1.28, accuracy: 0.0001)
        XCTAssertEqual(sad.scaleY, 0.80, accuracy: 0.0001)
        XCTAssertEqual(sad.dropY, 4.5, accuracy: 0.0001)
    }

    func testArmPosesPerMood() {
        let energetic = PinMotion.armPose(for: .energetic)
        XCTAssertEqual(energetic.y, 112)
        XCTAssertEqual(energetic.leftDeg, 56)
        XCTAssertEqual(energetic.rightDeg, -56)

        let calm = PinMotion.armPose(for: .calm)
        XCTAssertEqual(calm.y, 118)
        XCTAssertEqual(calm.leftDeg, 28)
        XCTAssertEqual(calm.rightDeg, -28)

        let tired = PinMotion.armPose(for: .tired)
        XCTAssertEqual(tired.y, 124)
        XCTAssertEqual(tired.leftDeg, 10)
        XCTAssertEqual(tired.rightDeg, -10)

        let sad = PinMotion.armPose(for: .sad)
        XCTAssertEqual(sad.y, 122)
        XCTAssertEqual(sad.leftDeg, 16)
        XCTAssertEqual(sad.rightDeg, -16)
    }

    func testCrownDurations() {
        XCTAssertEqual(PinMotion.crownDurationMs(for: .energetic), 3_300)
        XCTAssertEqual(PinMotion.crownDurationMs(for: .calm), 5_500)
        XCTAssertEqual(PinMotion.crownDurationMs(for: .tired), 6_400)
        XCTAssertEqual(PinMotion.crownDurationMs(for: .sad), 4_600)
    }

    func testMicroMotionAtRestStart() {
        let energetic = PinMotion.microMotion(for: .energetic, elapsedMs: 0)
        XCTAssertEqual(energetic.crownRotation, -1.8, accuracy: 0.0001)
        XCTAssertEqual(energetic.crownScaleY, 0.98, accuracy: 0.0001)
        XCTAssertEqual(energetic.leftArmDegrees, 0)
        XCTAssertEqual(energetic.rightArmDegrees, 0)
        XCTAssertEqual(energetic.blinkScaleY, 1)

        let calm = PinMotion.microMotion(for: .calm, elapsedMs: 0)
        XCTAssertEqual(calm.crownRotation, -2.4, accuracy: 0.0001)
        XCTAssertEqual(calm.crownScaleY, 1)
        XCTAssertEqual(calm.leftArmDegrees, -2)
        XCTAssertEqual(calm.rightArmDegrees, 2)
        XCTAssertEqual(calm.blinkScaleY, 1)

        let tired = PinMotion.microMotion(for: .tired, elapsedMs: 0)
        XCTAssertEqual(tired.crownRotation, -0.8, accuracy: 0.0001)
        XCTAssertEqual(tired.crownScaleY, 1)
        XCTAssertEqual(tired.leftArmDegrees, 0)
        XCTAssertEqual(tired.rightArmDegrees, 0)

        let sad = PinMotion.microMotion(for: .sad, elapsedMs: 0)
        XCTAssertEqual(sad.crownRotation, 0)
        XCTAssertEqual(sad.crownScaleY, 1)
        XCTAssertEqual(sad.leftArmDegrees, 0)
        XCTAssertEqual(sad.rightArmDegrees, 0)
    }

    func testEnergeticMicroMotionAtHalfCycle() {
        let values = PinMotion.microMotion(for: .energetic, elapsedMs: 1_650)
        XCTAssertEqual(values.crownRotation, 2.2, accuracy: 0.0001)
        XCTAssertEqual(values.crownScaleY, 1.04, accuracy: 0.0001)
        XCTAssertEqual(values.leftArmDegrees, 10, accuracy: 0.0001)
        XCTAssertEqual(values.rightArmDegrees, -10, accuracy: 0.0001)
    }

    func testBlinkScaleClosesAndReopens() {
        XCTAssertEqual(PinMotion.blinkScale(elapsedMs: 0), 1)
        XCTAssertEqual(PinMotion.blinkScale(elapsedMs: 4_600 * 0.94), 0.08, accuracy: 0.0001)
        XCTAssertEqual(PinMotion.blinkScale(elapsedMs: 4_600 * 0.985), 1)
        // Only energetic blinks.
        XCTAssertEqual(PinMotion.microMotion(for: .calm, elapsedMs: 4_600 * 0.94).blinkScaleY, 1)
        XCTAssertEqual(
            PinMotion.microMotion(for: .energetic, elapsedMs: 4_600 * 0.94).blinkScaleY,
            0.08,
            accuracy: 0.0001
        )
    }
}
