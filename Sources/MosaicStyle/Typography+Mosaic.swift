// MosaicStyle v0.1.0 — warm personal-archive palette for Katafract Mosaic-family apps (MeritMosaic, AeroMosaic, MeridianMosaic). Peer to KatafractStyle (katafract-io/KatafractStyle).

import SwiftUI

/// Mosaic typography tokens.
///
/// Intentionally diverges from KatafractStyle's authoritative serif-heavy look.
/// Mosaic is warmer, more hand-made, more typed-letter than engraved-plaque.
///
/// Display still uses serif (narrative context), but at a lighter weight and
/// smaller default size than KatafractStyle — less proclamation, more invitation.
/// Body and headline stay system sans, letting the palette carry the warmth
/// rather than the typeface.
///
/// The standout Mosaic-specific token is mosaicJournal — a serif face at
/// reading size for diary/journal content, distinct from both the hero
/// display context and the utility body context.
public extension Font {

    // MARK: - Display

    /// Hero headers — serif design, regular weight. Feels like a chapter heading
    /// in a personal journal rather than an engraved proclamation.
    /// 34pt default (vs kataDisplay's 40pt bold — deliberately smaller and softer).
    static func mosaicDisplay(_ size: CGFloat = 34, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .serif)
    }

    // MARK: - Headline

    /// Section headers — system sans, medium weight. Clear and warm without ceremony.
    /// 22pt default.
    static func mosaicHeadline(_ size: CGFloat = 22, weight: Font.Weight = .medium) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    // MARK: - Body

    /// Body copy — system sans, regular. 16pt default.
    static func mosaicBody(_ size: CGFloat = 16, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    /// Journal and diary text — the hero font for a Mosaic app's main content.
    ///
    /// Serif at reading size (17pt) gives diary entries and achievement records
    /// the texture of a letter rather than a database row. This is the token
    /// that makes Mosaic apps feel tactile and personal.
    /// No KatafractStyle equivalent — this is Mosaic-specific.
    static func mosaicJournal(_ size: CGFloat = 17, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .serif)
    }

    // MARK: - Caption + Mono

    /// Small caption for dates, footers, attribution. 12pt default, system sans.
    static func mosaicCaption(_ size: CGFloat = 12, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    /// Monospace for timestamps, metadata chips, identifiers. 13pt default.
    /// Used for dates on photos, location codes, trip IDs — the data layer
    /// beneath the warmth.
    static func mosaicMono(_ size: CGFloat = 13, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .monospaced)
    }
}
