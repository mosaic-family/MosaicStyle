// MosaicStyle v0.1.0 — warm personal-archive palette for Katafract Mosaic-family apps (MeritMosaic, AeroMosaic, MeridianMosaic). Peer to KatafractStyle (katafract-io/KatafractStyle).

import XCTest
import SwiftUI
@testable import MosaicStyle

final class ColorTests: XCTestCase {

    /// Verify that the palette token constants are accessible.
    /// Compilation failure = test failure for design tokens.
    func testPaletteTokensAreAccessible() throws {
        let tokens: [(String, Color)] = [
            ("mosaicClay", .mosaicClay),
            ("mosaicLinen", .mosaicLinen),
            ("mosaicInk", .mosaicInk),
            ("mosaicAmber", .mosaicAmber),
            ("mosaicSage", .mosaicSage),
            ("mosaicDusk", .mosaicDusk),
        ]
        XCTAssertEqual(tokens.count, 6)
    }

    func testSemanticAliasesMatchPrimaries() {
        // Semantic aliases must map to their declared primary tokens.
        XCTAssertEqual(
            Color.mosaicSurface.description,
            Color.mosaicLinen.description,
            "mosaicSurface must equal mosaicLinen"
        )
        XCTAssertEqual(
            Color.mosaicOnSurface.description,
            Color.mosaicInk.description,
            "mosaicOnSurface must equal mosaicInk"
        )
        XCTAssertEqual(
            Color.mosaicAccent.description,
            Color.mosaicClay.description,
            "mosaicAccent must equal mosaicClay"
        )
    }

    func testVersionConstant() {
        XCTAssertFalse(MosaicStyle.version.isEmpty)
        XCTAssertTrue(MosaicStyle.version.hasPrefix("0."))
    }

    func testFamilyAppsCount() {
        XCTAssertEqual(MosaicStyle.familyApps.count, 3)
    }
}
