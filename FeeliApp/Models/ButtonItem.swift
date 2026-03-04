import Foundation

struct ButtonItem: Identifiable, Hashable {
    var id = UUID()
    let label: GenderedText
    let speech: GenderedText
    let emoji: String
}
