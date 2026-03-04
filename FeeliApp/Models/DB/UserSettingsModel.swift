import Foundation
import SwiftData

/// Singleton-style settings row. Always query for first(), create if missing.
@Model
final class UserSettingsModel {
    var selectedVoice: String
    var lastCategoryId: String

    init(selectedVoice: String = "he-IL-Wavenet-A", lastCategoryId: String = "home") {
        self.selectedVoice = selectedVoice
        self.lastCategoryId = lastCategoryId
    }
}
