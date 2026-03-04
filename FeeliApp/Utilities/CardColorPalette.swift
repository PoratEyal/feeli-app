import SwiftUI

struct CardColor {
    let border: Color
    let background: Color
    let label: Color
}

/// Cycling color palette matching the web app's `cardColors` array.
let cardColors: [CardColor] = [
    CardColor(border: Color(hex: "#c084fc"), background: Color(hex: "#f3e8ff"), label: Color(hex: "#a855f7")),
    CardColor(border: Color(hex: "#f87171"), background: Color(hex: "#fee2e2"), label: Color(hex: "#ef4444")),
    CardColor(border: Color(hex: "#60a5fa"), background: Color(hex: "#dbeafe"), label: Color(hex: "#3b82f6")),
    CardColor(border: Color(hex: "#facc15"), background: Color(hex: "#fef9c3"), label: Color(hex: "#eab308")),
    CardColor(border: Color(hex: "#34d399"), background: Color(hex: "#d1fae5"), label: Color(hex: "#10b981")),
    CardColor(border: Color(hex: "#c084fc"), background: Color(hex: "#f5d0fe"), label: Color(hex: "#a855f7")),
    CardColor(border: Color(hex: "#f472b6"), background: Color(hex: "#fce7f3"), label: Color(hex: "#ec4899")),
    CardColor(border: Color(hex: "#fb923c"), background: Color(hex: "#fed7aa"), label: Color(hex: "#f97316")),
]

extension Array where Element == CardColor {
    func color(for index: Int) -> CardColor {
        self[index % count]
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}
