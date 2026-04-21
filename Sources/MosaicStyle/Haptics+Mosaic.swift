// MosaicStyle v0.1.0 — warm personal-archive palette for Katafract Mosaic-family apps (MeritMosaic, AeroMosaic, MeridianMosaic). Peer to KatafractStyle (katafract-io/KatafractStyle).

import Foundation
#if canImport(UIKit)
import UIKit
#endif

/// Mosaic-specific haptic vocabulary for personal-archive interactions.
///
/// KataHaptic (from KatafractStyle) covers Enclave-app semantics: vault unlock,
/// biometric pass, destructive delete. MosaicHaptic covers the softer, warmer
/// events that Mosaic apps generate: journaling, archiving, navigating memories.
///
/// Apps may import both packages and use both enums — KataHaptic for any
/// shared Katafract infrastructure (e.g., sub activation) and MosaicHaptic for
/// content interactions specific to the Mosaic lane.
///
/// Never call UIImpactFeedbackGenerator directly. Always go through MosaicHaptic
/// or KataHaptic so the haptic design language stays consistent.
public enum MosaicHaptic {

    /// Journal entry saved, photo archived, record committed.
    ///
    /// Light impact — softer than KataHaptic.saved (.medium) because the act
    /// of capturing a memory should feel effortless, not transactional.
    case capture

    /// Achievement logged, trip completed, milestone reached.
    ///
    /// Notification success — a moment of recognition without heavy celebration.
    /// Followed by a second light impact to give it a distinct two-beat feel.
    case milestone

    /// Navigating through the archive — scrolling through photos, swiping
    /// between memories, selecting a date range.
    ///
    /// Selection changed — the subtlest haptic in the library, almost imperceptible.
    /// Should feel like turning a page, not pressing a button.
    case browse

    /// Fire the haptic once, synchronously, on the main thread.
    ///
    /// No-ops silently on platforms without UIKit (macOS app target, CLI tools,
    /// Swift Package tests). Guard is identical to KataHaptic pattern.
    @MainActor
    public func fire() {
        #if canImport(UIKit)
        switch self {
        case .capture:
            let g = UIImpactFeedbackGenerator(style: .light)
            g.prepare()
            g.impactOccurred()

        case .milestone:
            let g = UINotificationFeedbackGenerator()
            g.prepare()
            g.notificationOccurred(.success)

        case .browse:
            let g = UISelectionFeedbackGenerator()
            g.prepare()
            g.selectionChanged()
        }
        #endif
    }
}
