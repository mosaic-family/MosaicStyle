# MosaicStyle

Warm personal-archive palette for Katafract Mosaic-family apps: MeritMosaic, AeroMosaic, MeridianMosaic.

Peer package to KatafractStyle (katafract-io/KatafractStyle). The two packages share no code.
An app imports whichever fits its lane, or both if it surfaces content from both lanes.

---

## Design language

Cold, sapphire-and-gold is Katafract Enclave. Mosaic is the opposite: warm, hand-made, personal.
Every token is rooted in terracotta, linen, and amber. No blues. No cyans. One tonal family.

---

## Color tokens

| Token | Hex | Role |
|---|---|---|
| Color.mosaicClay | #B85C38 | Primary accent -- terracotta CTAs, active tabs, link text |
| Color.mosaicLinen | #F4EDE0 | Canvas background -- warm off-white, unbleached paper |
| Color.mosaicInk | #1F1A15 | Body text -- warm deep brown-black |
| Color.mosaicAmber | #D9A54A | Secondary accent -- timestamps, metadata chips, highlights |
| Color.mosaicSage | #8FA37E | Tertiary -- success states, active indicators |
| Color.mosaicDusk | #2A241C | Dark-mode surface -- warm equivalent of kataNavy |
| Color.mosaicSurface | alias | = mosaicLinen |
| Color.mosaicOnSurface | alias | = mosaicInk |
| Color.mosaicAccent | alias | = mosaicClay |

## Typography tokens

| Token | Size | Weight | Design | Role |
|---|---|---|---|---|
| Font.mosaicDisplay | 34pt | .regular | serif | Hero headers -- soft invitation, not proclamation |
| Font.mosaicHeadline | 22pt | .medium | sans | Section headers |
| Font.mosaicBody | 16pt | .regular | sans | Body copy |
| Font.mosaicJournal | 17pt | .regular | serif | Journal/diary text -- hero font for personal content |
| Font.mosaicCaption | 12pt | .regular | sans | Dates, footers, attribution |
| Font.mosaicMono | 13pt | .regular | mono | Timestamps, IDs, metadata chips |

## Haptic tokens

| Token | Mapping | Semantic |
|---|---|---|
| MosaicHaptic.capture | UIImpactFeedbackGenerator(.light) | Journal entry saved, photo archived |
| MosaicHaptic.milestone | UINotificationFeedbackGenerator(.success) | Achievement logged, trip completed |
| MosaicHaptic.browse | UISelectionFeedbackGenerator | Scrolling through archive, swiping memories |

Use KataHaptic from KatafractStyle for shared Katafract infrastructure events.

---

## Adoption

1. Add the package in Xcode: File > Add Package Dependency > https://github.com/mosaic-family/MosaicStyle
2. import MosaicStyle at the top of any Swift file that needs palette or haptic tokens.
3. Use tokens directly: Color.mosaicClay, Font.mosaicJournal(), MosaicHaptic.capture.fire()

---

## Version history

- v0.1.0 -- Initial palette: 6 color tokens + 3 semantic aliases + 6 typography tokens + 3 haptic tokens.

---

Built by Katafract LLC.
