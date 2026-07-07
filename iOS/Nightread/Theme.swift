import SwiftUI

/// Bespoke palette + type for Nightread - Bedtime Reading Log.
enum Theme {
    static let background = Color(hex: "#0F1A20")
    static let primary = Color(hex: "#233D4D")
    static let secondary = Color(hex: "#5A7A8C")
    static let accent = Color(hex: "#FE7F2D")
    static let cardBackground = Color(hex: "#0F1A20").opacity(0.6)

    static let titleFont = Font.custom("Iowan Old Style", size: 28).weight(.bold)
    static let headlineFont = Font.custom("Iowan Old Style", size: 18).weight(.semibold)
    static let bodyFont = Font.custom("Iowan Old Style", size: 16)
    static let captionFont = Font.custom("Iowan Old Style", size: 13)
}

extension Color {
    init(hex: String) {
        let hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255.0
        let g = Double((rgb >> 8) & 0xFF) / 255.0
        let b = Double(rgb & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}
