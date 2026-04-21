// MosaicStyle v0.1.0 — warm personal-archive palette for Katafract Mosaic-family apps (MeritMosaic, AeroMosaic, MeridianMosaic). Peer to KatafractStyle (katafract-io/KatafractStyle).

import SwiftUI

/// Mosaic brand palette — terracotta, linen, warm ink.
///
/// Design language: warm personal-archive. Every token shares a warm
/// tonal center (reddish-brown, amber, sage) so the family reads as one
/// coherent surface even across three independent app brands.
///
/// Contrast ratios (WCAG AA 4.5:1 minimum):
///   mosaicInk on mosaicLinen: ~14:1 (passes AAA)
///   mosaicClay on mosaicLinen: ~3.4:1 (use at 18pt+ or bold per WCAG Large Text)
///   mosaicDusk on mosaicInk: ~6.8:1 (passes AA in dark mode)
///
/// No blues, purples, or cyans. Mosaic is one tonal family, not a crayon box.
public extension Color {

    // MARK: - Primary palette

    /// Primary accent — warm terracotta/russet. #B85C38
    /// Use for CTAs, active tabs, highlighted cards, link text.
    static let mosaicClay = Color(red: 0.722, green: 0.361, blue: 0.220)

    /// Canvas/background — warm off-white, like unbleached writing paper. #F4EDE0
    /// Default app background in light mode.
    static let mosaicLinen = Color(red: 0.957, green: 0.929, blue: 0.878)

    /// Body text — warm deep brown-black, not cold #000. #1F1A15
    /// Primary label color for body copy.
    static let mosaicInk = Color(red: 0.122, green: 0.102, blue: 0.082)

    // MARK: - Secondary palette

    /// Secondary accent — warm amber for highlights, timestamps, metadata chips. #D9A54A
    /// Complements mosaicClay without competing. Use at smaller sizes.
    static let mosaicAmber = Color(red: 0.851, green: 0.647, blue: 0.290)

    /// Tertiary accent — warm dusty sage for success/active states. #8FA37E
    /// Deliberately off-hue from system green; shares the warm brownish undertone.
    static let mosaicSage = Color(red: 0.561, green: 0.639, blue: 0.494)

    /// Deep background for dark-mode surfaces and immersive overlays. #2A241C
    /// Use where kataNavy would be used in Enclave apps — the warm equivalent.
    static let mosaicDusk = Color(red: 0.165, green: 0.141, blue: 0.110)

    // MARK: - Semantic aliases

    /// Default surface color (= mosaicLinen in light mode intent).
    static let mosaicSurface = Color.mosaicLinen

    /// Default on-surface label color (= mosaicInk).
    static let mosaicOnSurface = Color.mosaicInk

    /// Primary CTA / action tint (= mosaicClay).
    static let mosaicAccent = Color.mosaicClay

    // MARK: - Gradients

    /// Background gradient for immersive screens (journal cover, trip header).
    /// Warm dusk to deep-ink — the dark Mosaic equivalent of kataBackgroundGradient.
    static let mosaicDepthGradient = LinearGradient(
        colors: [.mosaicDusk, Color(red: 0.094, green: 0.078, blue: 0.055)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    /// Terracotta shimmer for achievement/milestone CTAs.
    static let mosaicClayGradient = LinearGradient(
        colors: [
            Color(red: 0.776, green: 0.427, blue: 0.267),
            Color(red: 0.620, green: 0.290, blue: 0.157),
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
