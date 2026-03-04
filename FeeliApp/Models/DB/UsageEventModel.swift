import Foundation
import SwiftData

@Model
final class UsageEventModel {
    var id: UUID
    var timestamp: Date
    /// Category id, e.g. "emotions", "home", "my-words"
    var categoryId: String
    /// The Hebrew label that was tapped
    var buttonLabel: String
    var isMyWord: Bool

    init(categoryId: String, buttonLabel: String, isMyWord: Bool = false) {
        self.id = UUID()
        self.timestamp = Date()
        self.categoryId = categoryId
        self.buttonLabel = buttonLabel
        self.isMyWord = isMyWord
    }
}
