import SwiftUI

struct PinBody: View {
    let mood: Mood
    var size: CGFloat? = nil

    @State private var startDate = Date()

    private static let SIZE: CGFloat = PinGeometry.SIZE

    var body: some View {
        TimelineView(.animation) { timeline in
            let elapsedMs = timeline.date.timeIntervalSince(startDate) * 1_000
            let micro = PinMotion.microMotion(for: mood, elapsedMs: elapsedMs)
            let pose = PinMotion.crownPose(for: mood)

            ZStack {
                PinCrown(layer: .back, pose: pose, micro: micro)
                PinArms(mood: mood, micro: micro)
                PinFruit()
                PinCrown(layer: .front, pose: pose, micro: micro)
                PinFace(mood: mood, blinkScale: micro.blinkScaleY)
                PinPaws()
            }
            .frame(width: Self.SIZE, height: Self.SIZE)
        }
        .scaleEffect((size ?? Self.SIZE) / Self.SIZE)
        .onAppear { startDate = Date() }
        .onChange(of: mood) { _ in startDate = Date() }
    }
}

#if DEBUG
#Preview("Pin — all moods") {
    VStack(spacing: 20) {
        ForEach([[Mood.energetic, .calm], [.tired, .sad]], id: \.self) { row in
            HStack(spacing: 20) {
                ForEach(row, id: \.self) { mood in
                    VStack(spacing: 6) {
                        PinBody(mood: mood)
                            .frame(width: PET_SIZE, height: PET_SIZE)
                        Text(mood.rawValue)
                            .font(.caption)
                    }
                }
            }
        }
    }
    .padding()
    .background(Color(hex: "#F7B733").opacity(0.2))
}
#endif
