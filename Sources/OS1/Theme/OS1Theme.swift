import SwiftUI

// MARK: - Color tokens

/// Semantic color tokens for the Orgo Desktop design system.
///
/// Token NAMES are inherited from the upstream OS1 design system
/// (coral/cream) — they're referenced in dozens of views and renaming
/// would ripple everywhere. The VALUES are Orgo Desktop's paper-white
/// industrial palette: charcoal hero on paper-white background, with
/// graphite chrome and three desaturated industrial-accent status
/// colors.
///
/// Role mapping after the industrial repaint:
///   • bgCream/bgBeige     → paper / slightly darker paper (was warm cream)
///   • coral*              → charcoal hero family (was warm orange)
///   • icon*               → graphite chrome (was warm tan)
///   • onCoral*            → white-on-charcoal (unchanged structurally)
///   • onCream*            → near-black-on-paper (was warm brown)
///   • glass*              → white overlays on charcoal hero (unchanged)
///   • darkOverlay         → black overlay for inset chips on charcoal
///   • warning/danger/success → desaturated industrial accents
struct OS1Palette: Sendable {
    // Paper-white — the main background (was warm cream/beige)
    let bgCream: Color
    let bgBeige: Color

    // Charcoal hero family — the bold dark surface (was coral viewport)
    let coral: Color          // #1a1a1a — the canonical hero (charcoal)
    let coral500: Color       // #222222 — slight variant
    let coral400: Color       // #2e2e2e — lighter variant
    let coral300: Color       // #454545 — lightest, for soft accents
    let coral600: Color       // #0a0a0a — deepest, hover/pressed

    // Graphite icon family — for chrome on paper (was warm tan)
    let iconStroke: Color
    let iconStrokeHover: Color
    let iconWarm: Color
    let iconTan: Color
    let iconCoral: Color
    let iconPurple: Color

    // On-charcoal text (white reads on the charcoal hero surface)
    let onCoralPrimary: Color    // ~95% white
    let onCoralSecondary: Color  // ~70% white
    let onCoralMuted: Color      // ~50% white

    // On-paper text (near-black that reads on paper bg)
    let onCreamPrimary: Color
    let onCreamSecondary: Color
    let onCreamMuted: Color

    // Translucent overlays for glassy surfaces on the charcoal hero
    let glassFill: Color
    let glassBorder: Color
    let glassFillHover: Color
    let glassBorderHover: Color

    // Subtle dark overlays for inset chips on the charcoal hero
    let darkOverlay: Color

    // Accent / status hints — desaturated so they read on paper without
    // breaking the strict monochrome feel
    let warning: Color
    let danger: Color
    let success: Color

    static let standard = OS1Palette(
        bgCream: Color(hex: 0xF4F2EE),
        bgBeige: Color(hex: 0xE8E5DF),

        coral:    Color(hex: 0x1A1A1A),
        coral500: Color(hex: 0x222222),
        coral400: Color(hex: 0x2E2E2E),
        coral300: Color(hex: 0x454545),
        coral600: Color(hex: 0x0A0A0A),

        iconStroke:      Color(red: 122/255, green: 122/255, blue: 122/255, opacity: 0.90),
        iconStrokeHover: Color(red:  59/255, green:  59/255, blue:  59/255, opacity: 1.00),
        iconWarm:        Color(red: 154/255, green: 154/255, blue: 154/255, opacity: 0.85),
        iconTan:         Color(red: 136/255, green: 136/255, blue: 136/255, opacity: 0.80),
        iconCoral:       Color(hex: 0x1A1A1A),
        iconPurple:      Color(red: 110/255, green: 110/255, blue: 110/255, opacity: 0.85),

        onCoralPrimary:   .white.opacity(0.95),
        onCoralSecondary: .white.opacity(0.70),
        onCoralMuted:     .white.opacity(0.50),

        onCreamPrimary:   Color(red:  26/255, green:  26/255, blue:  26/255, opacity: 0.92),
        onCreamSecondary: Color(red:  59/255, green:  59/255, blue:  59/255, opacity: 0.78),
        onCreamMuted:     Color(red: 102/255, green: 102/255, blue: 102/255, opacity: 0.55),

        glassFill:        .white.opacity(0.10),
        glassBorder:      .white.opacity(0.30),
        glassFillHover:   .white.opacity(0.20),
        glassBorderHover: .white.opacity(0.50),

        darkOverlay:      .black.opacity(0.22),

        warning:          Color(hex: 0xA87D32),  // brass / caution paint
        danger:           Color(hex: 0x8B2C2C),  // oxblood / rust
        success:          Color(hex: 0x4A6B5C)   // patina
    )
}

// MARK: - Typography roles

/// Typography roles for OS1. Each role wraps a SwiftUI `Font` plus the
/// tracking (letter-spacing) the OS-1 design system applies.
struct OS1Typography: Sendable {
    static let dmSans = "DMSans"           // PostScript family name (no space)
    static let dmSansSpaced = "DM Sans"    // Display family name (some macOS APIs use this)

    /// Cinematic outlined hero title. Used sparingly — the `Begin` screen
    /// pattern from OS-1's StartScene.
    let titleHero: OS1FontStyle
    /// Section headers — workspace name, page titles in the hero coral
    /// surface.
    let titleSection: OS1FontStyle
    /// Smaller heading — panel titles, host card headers.
    let titlePanel: OS1FontStyle
    /// Body paragraph copy.
    let body: OS1FontStyle
    /// Body emphasis (medium weight).
    let bodyEmphasis: OS1FontStyle
    /// Field/property labels above inputs and metadata.
    let label: OS1FontStyle
    /// Small uppercase status / hint / button-secondary text.
    let smallCaps: OS1FontStyle
    /// Status/console-style monospaced read-only text.
    let mono: OS1FontStyle
    /// "Orgo" — Arial 700 wordmark for the brand lockup.
    let brandLockupName: OS1FontStyle
    /// "DESKTOP · COMPUTER USE" — uppercase 8 px Arial 700 descriptor.
    let brandLockupDescriptor: OS1FontStyle

    static let standard = OS1Typography(
        titleHero: OS1FontStyle(
            font: .custom(OS1Typography.dmSans, size: 96, relativeTo: .largeTitle)
                .weight(.thin),
            tracking: 8,
            lineSpacing: 4
        ),
        titleSection: OS1FontStyle(
            font: .custom(OS1Typography.dmSans, size: 32, relativeTo: .largeTitle)
                .weight(.light),
            tracking: 1.5,
            lineSpacing: 2
        ),
        titlePanel: OS1FontStyle(
            font: .custom(OS1Typography.dmSans, size: 17, relativeTo: .title3)
                .weight(.regular),
            tracking: 0.6,
            lineSpacing: 1
        ),
        body: OS1FontStyle(
            font: .custom(OS1Typography.dmSans, size: 14, relativeTo: .body)
                .weight(.light),
            tracking: 0.4,
            lineSpacing: 2
        ),
        bodyEmphasis: OS1FontStyle(
            font: .custom(OS1Typography.dmSans, size: 14, relativeTo: .body)
                .weight(.medium),
            tracking: 0.4,
            lineSpacing: 2
        ),
        label: OS1FontStyle(
            font: .custom(OS1Typography.dmSans, size: 11, relativeTo: .caption)
                .weight(.regular),
            tracking: 1.4,
            lineSpacing: 0,
            transform: .uppercase
        ),
        smallCaps: OS1FontStyle(
            font: .custom(OS1Typography.dmSans, size: 11, relativeTo: .footnote)
                .weight(.regular),
            tracking: 1.6,
            lineSpacing: 0,
            transform: .uppercase
        ),
        mono: OS1FontStyle(
            font: .system(.caption, design: .monospaced).weight(.regular),
            tracking: 0,
            lineSpacing: 1
        ),
        brandLockupName: OS1FontStyle(
            font: Font.custom("Helvetica-BoldOblique", size: 18),  // resolved through fallback for Element/Software weights
            tracking: 0,
            lineSpacing: 0
        ),
        brandLockupDescriptor: OS1FontStyle(
            font: Font.custom("Helvetica-Bold", size: 8),
            tracking: 1.4,
            lineSpacing: 0,
            transform: .uppercase
        )
    )
}

/// A typography role bundles font + tracking + transform. Use
/// `Text("…").os1(theme.typography.body)` to apply.
struct OS1FontStyle: Sendable {
    enum Transform: Sendable {
        case none, uppercase, lowercase
    }

    let font: Font
    let tracking: CGFloat
    let lineSpacing: CGFloat
    let transform: Transform

    init(font: Font, tracking: CGFloat = 0, lineSpacing: CGFloat = 0, transform: Transform = .none) {
        self.font = font
        self.tracking = tracking
        self.lineSpacing = lineSpacing
        self.transform = transform
    }
}

// MARK: - Motion timing

/// Motion timing — kept as constants so animations land in Phase 5+
/// reading from the same source.
struct OS1Motion: Sendable {
    let fast: Double         // 300 ms — hover, click feedback
    let medium: Double       // 600 ms — scene fades, panel transitions
    let slow: Double         // 1200 ms — ambient, hero reveals

    static let standard = OS1Motion(fast: 0.3, medium: 0.6, slow: 1.2)
}

// MARK: - Theme bundle

struct OS1Theme: Sendable {
    var palette: OS1Palette
    var typography: OS1Typography
    var motion: OS1Motion

    static let standard = OS1Theme(
        palette: .standard,
        typography: .standard,
        motion: .standard
    )
}

// MARK: - Environment integration

private struct OS1ThemeKey: EnvironmentKey {
    static let defaultValue: OS1Theme = .standard
}

extension EnvironmentValues {
    var os1Theme: OS1Theme {
        get { self[OS1ThemeKey.self] }
        set { self[OS1ThemeKey.self] = newValue }
    }
}

extension View {
    /// Applies the standard OS1 theme to a subtree.
    func os1Theme(_ theme: OS1Theme = .standard) -> some View {
        environment(\.os1Theme, theme)
    }

    /// Applies an `OS1FontStyle` (font + tracking + transform).
    func os1Style(_ style: OS1FontStyle) -> some View {
        modifier(OS1FontStyleModifier(style: style))
    }
}

private struct OS1FontStyleModifier: ViewModifier {
    let style: OS1FontStyle

    func body(content: Content) -> some View {
        let base = content
            .font(style.font)
            .tracking(style.tracking)
            .lineSpacing(style.lineSpacing)

        switch style.transform {
        case .none:
            base
        case .uppercase:
            base.textCase(.uppercase)
        case .lowercase:
            base.textCase(.lowercase)
        }
    }
}

extension Text {
    /// Apply font + tracking from an `OS1FontStyle` directly to a `Text`.
    /// Use `.os1Style(_:)` on the parent view for full styling including
    /// case transforms.
    func os1(_ style: OS1FontStyle) -> Text {
        self
            .font(style.font)
            .tracking(style.tracking)
    }
}

// MARK: - Color hex helper

extension Color {
    /// `Color(hex: 0xC65A43)` for terse palette declarations.
    init(hex: UInt32, opacity: Double = 1.0) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >>  8) & 0xFF) / 255.0
        let b = Double((hex >>  0) & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: opacity)
    }
}
