import SwiftUI

// MARK: - MosaicProgressArc

/// A branded circular progress arc for the Mosaic-family lane.
///
/// Warm, thicker stroke (2 pt, `mosaicClay`) versus the hairline Katafract ring —
/// reflecting the Mosaic design language of "warm fades and gentle scale-ins".
///
/// - Determinate: pass a `progress` value in `0.0...1.0`.
/// - Indeterminate: pass `nil` (or omit) — the arc rotates continuously at 1.5 s/turn.
///
/// Example:
/// ```swift
/// // Indeterminate, 28 pt default
/// MosaicProgressArc()
///
/// // Determinate with camera glyph
/// MosaicProgressArc(progress: uploadFraction, systemImage: "camera.fill")
/// ```
public struct MosaicProgressArc: View {

    // MARK: - Init

    private let progress: Double?
    private let size: CGFloat
    private let systemImage: String?

    /// Creates a progress arc.
    /// - Parameters:
    ///   - progress: A value in `0.0...1.0`, or `nil` for indeterminate mode.
    ///   - size:     Diameter of the arc in points. Default 28.
    ///   - systemImage: Optional SF Symbol drawn at 45 % of `size` in the centre.
    public init(progress: Double? = nil, size: CGFloat = 28, systemImage: String? = nil) {
        self.progress = progress
        self.size = size
        self.systemImage = systemImage
    }

    // MARK: - State

    @State private var rotation: Double = 0

    // MARK: - Body

    public var body: some View {
        ZStack {
            // Backing track
            Circle()
                .stroke(Color.mosaicClay.opacity(0.15), lineWidth: 2)
                .frame(width: size, height: size)

            if let p = progress {
                // Determinate arc
                Circle()
                    .trim(from: 0, to: p)
                    .stroke(Color.mosaicClay, style: StrokeStyle(lineWidth: 2, lineCap: .round))
                    .frame(width: size, height: size)
                    .rotationEffect(.degrees(-90))
            } else {
                // Indeterminate arc — warm lane spins at 1.5 s/turn (gentler than Katafract)
                Circle()
                    .trim(from: 0, to: 0.3)
                    .stroke(Color.mosaicClay, style: StrokeStyle(lineWidth: 2, lineCap: .round))
                    .frame(width: size, height: size)
                    .rotationEffect(.degrees(rotation))
                    .onAppear {
                        withAnimation(
                            .linear(duration: 1.5)
                            .repeatForever(autoreverses: false)
                        ) {
                            rotation = 360
                        }
                    }
            }

            // Optional centre glyph — no symbolEffect pulse (Mosaic = gentle, not pulsing)
            if let name = systemImage {
                Image(systemName: name)
                    .font(.system(size: size * 0.45))
                    .foregroundStyle(Color.mosaicClay)
            }
        }
    }
}

// MARK: - Preview

#if DEBUG
#Preview("MosaicProgressArc") {
    VStack(spacing: 32) {
        // Determinate at 60 %
        VStack(spacing: 8) {
            MosaicProgressArc(progress: 0.6, size: 28)
            Text("Determinate 60 %")
                .font(.caption)
                .foregroundStyle(Color.mosaicClay)
        }

        // Indeterminate
        VStack(spacing: 8) {
            MosaicProgressArc(size: 28)
            Text("Indeterminate")
                .font(.caption)
                .foregroundStyle(Color.mosaicClay)
        }

        // With camera glyph
        VStack(spacing: 8) {
            MosaicProgressArc(progress: 0.6, size: 44, systemImage: "camera.fill")
            Text("With camera.fill glyph")
                .font(.caption)
                .foregroundStyle(Color.mosaicClay)
        }

        // Indeterminate + glyph (no pulse — warm fade)
        VStack(spacing: 8) {
            MosaicProgressArc(size: 44, systemImage: "camera.fill")
            Text("Indeterminate + glyph")
                .font(.caption)
                .foregroundStyle(Color.mosaicClay)
        }
    }
    .padding(40)
    .background(Color.mosaicLinen)
}
#endif
