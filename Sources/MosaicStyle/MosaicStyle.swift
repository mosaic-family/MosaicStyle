// MosaicStyle v0.1.0 — warm personal-archive palette for Katafract Mosaic-family apps (MeritMosaic, AeroMosaic, MeridianMosaic). Peer to KatafractStyle (katafract-io/KatafractStyle).

import SwiftUI

/// Package-level constants for MosaicStyle.
///
/// MosaicStyle is a peer package to KatafractStyle — not a dependency of it.
/// Apps targeting the Mosaic lane import MosaicStyle. Apps targeting both lanes
/// (e.g., a shared utility surface) may import both without conflict.
public enum MosaicStyle {

    /// Current palette version. Bump this when any Color or Font token changes
    /// so consuming apps can audit their adoption at a glance.
    public static let version = "0.1.0"

    /// Warm personal-archive design family covers three app brands:
    /// MeritMosaic (meritmosaic.io), AeroMosaic (aeromosaic.io),
    /// MeridianMosaic (meridianmosaic.io).
    public static let familyApps: [String] = [
        "MeritMosaic",
        "AeroMosaic",
        "MeridianMosaic",
    ]

    /// Footer attribution line shown in all Mosaic app About screens.
    public static let footerAttribution = "Built by Katafract LLC."

    // MARK: - Canonical URLs

    public static let meritMosaicURL = URL(string: "https://meritmosaic.io")!
    public static let aeroMosaicURL = URL(string: "https://aeromosaic.io")!
    public static let meridianMosaicURL = URL(string: "https://meridianmosaic.io")!
    public static let privacyURL = URL(string: "https://katafract.com/privacy.html")!
    public static let supportURL = URL(string: "https://katafract.com/support")!
}
