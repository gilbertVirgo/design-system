import SwiftUI

// House style tokens. Source: ~/design-system/DESIGN.md. Copy into the app. Light only.
// Bundle fonts/ and list them under UIAppFonts (iOS) or ATSApplicationFontsPath (Mac).

extension Color {
    init(hex: String) {
        let v = UInt64(hex.trimmingCharacters(in: CharacterSet(charactersIn: "#")), radix: 16) ?? 0
        self.init(red: Double((v >> 16) & 0xFF) / 255, green: Double((v >> 8) & 0xFF) / 255, blue: Double(v & 0xFF) / 255)
    }
}

enum Theme {
    static let ink = Color(hex: "#1B1A12")
    static let paper = Color(hex: "#FFFFFF")
    /// The live thing only. The app's DESIGN.md says what that is.
    static let signal = Color(hex: "#F5CB00")
    static let grey = Color(hex: "#E7E5DA")
    static let line = Color(hex: "#D5D2BD")
    /// Second text colour. Never on `signal`.
    static let soft = Color(hex: "#5A5843")
    static let error = Color(hex: "#B3261E")
    static let labelWidth: CGFloat = 92
    static let margin: CGFloat = 16
    #if os(macOS)
    static let target: CGFloat = 32
    #else
    static let target: CGFloat = 44
    #endif
    static let ease = Animation.easeOut(duration: 0.12)
}

extension Font {
    /// Archivo at one of the steps 13, 15, 17, 21, 26. Scales with Dynamic Type.
    static func house(_ size: CGFloat = 17, _ weight: Font.Weight = .regular) -> Font {
        let style: Font.TextStyle = size < 15 ? .footnote : size < 17 ? .subheadline : size < 21 ? .body : size < 26 ? .title3 : .title2
        let face = weight == .bold ? "Archivo-Bold" : weight == .semibold ? "Archivo-SemiBold" : "Archivo-Regular"
        return .custom(face, size: size, relativeTo: style).monospacedDigit()
    }

    /// The one large thing on a screen. Fixed: it scales to its width only.
    static func large(_ size: CGFloat) -> Font { .custom("ArchivoExtraCondensed-Bold", fixedSize: size).monospacedDigit() }
}
