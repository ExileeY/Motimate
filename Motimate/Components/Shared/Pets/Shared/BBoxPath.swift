import SwiftUI

/// Draws a path in pet-canvas coordinates with its gradient resolved against the
/// path's own bounding box (matching SVG `objectBoundingBox` gradients).
struct BBoxPath<S: ShapeStyle>: View {
    let path: Path
    let style: S

    var body: some View {
        let b = path.boundingRect
        ShiftedPathShape(path: path, origin: b.origin)
            .fill(style)
            .frame(width: b.width, height: b.height)
            .position(x: b.midX, y: b.midY)
    }
}

private struct ShiftedPathShape: Shape {
    let path: Path
    let origin: CGPoint

    func path(in rect: CGRect) -> Path {
        path.applying(CGAffineTransform(translationX: -origin.x, y: -origin.y))
    }
}
