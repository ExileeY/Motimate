import SwiftUI

struct Arc: View {
    let ox: CGFloat
    let oy: CGFloat
    let dx: CGFloat
    let dy: CGFloat
    let d: String
    let color: Color
    var lineWidth: CGFloat = 3
    var opacity: Double = 1

    var body: some View {
        svgPath("M \(ox + dx) \(oy + dy) \(d)")
            .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
            .opacity(opacity)
    }
}
