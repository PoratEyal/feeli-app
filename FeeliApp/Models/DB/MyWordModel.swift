import Foundation
import SwiftData

@Model
final class MyWordModel {
    var id: UUID
    var label: String
    var speech: String
    var emoji: String
    var createdAt: Date
    var tapCount: Int
    /// Reserved for future photo → AI → emoji feature.
    var sourceImageData: Data?

    init(label: String, speech: String, emoji: String) {
        self.id = UUID()
        self.label = label
        self.speech = speech
        self.emoji = emoji
        self.createdAt = Date()
        self.tapCount = 0
        self.sourceImageData = nil
    }
}
