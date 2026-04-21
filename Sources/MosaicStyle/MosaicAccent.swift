import SwiftUI

/// Convenience namespace for Mosaic-family brand accent colors.
///
/// Put one at the top of your scene so every downstream control inherits it:
/// ```swift
/// WindowGroup { RootView() }
///     .tint(MosaicAccent.clay)
/// ```
public enum MosaicAccent {
    /// Warm terracotta — primary CTAs and active states.
    public static let clay = Color.mosaicClay

    /// Dusty sage — success, active, or secondary states.
    public static let sage = Color.mosaicSage
}
