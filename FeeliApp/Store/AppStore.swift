import SwiftUI
import SwiftData

// MARK: - Search

struct SearchResultItem {
    let emoji: String
    let label: String
    let speech: String
}

// MARK: - Color scheme preference

enum AppColorScheme: String, CaseIterable {
    case system, light, dark

    /// Maps to SwiftUI's ColorScheme. nil = follow system.
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light:  return .light
        case .dark:   return .dark
        }
    }

    var label: String {
        switch self {
        case .system: return "מכשיר"
        case .light:  return "בהיר"
        case .dark:   return "כהה"
        }
    }

    var icon: String {
        switch self {
        case .system: return "iphone"
        case .light:  return "sun.max.fill"
        case .dark:   return "moon.fill"
        }
    }
}

@MainActor
@Observable
final class AppStore {
    // MARK: - Navigation
    var activeCategory: String = "home"

    // MARK: - Search
    var searchQuery: String = ""

    // MARK: - Theme
    var colorScheme: AppColorScheme {
        didSet {
            UserDefaults.standard.set(colorScheme.rawValue, forKey: "feeli-color-scheme")
        }
    }

    func setColorScheme(_ scheme: AppColorScheme) {
        colorScheme = scheme
    }

    // MARK: - Voice
    /// Persisted via UserDefaults with the same key as the web app for conceptual parity.
    var selectedVoice: String {
        didSet {
            UserDefaults.standard.set(selectedVoice, forKey: "feeli-tts-voice")
            tts.clearCache()
        }
    }
    var isFemale: Bool { selectedVoice == Constants.Voice.female }

    func setVoice(_ voice: String) {
        selectedVoice = voice
    }

    // MARK: - Services
    let tts: TTSService
    let emojiService: EmojiService

    // MARK: - Init
    init() {
        let api = APIClient()
        self.tts = TTSService(api: api)
        self.emojiService = EmojiService(api: api)

        let storedScheme = UserDefaults.standard.string(forKey: "feeli-color-scheme")
            .flatMap(AppColorScheme.init(rawValue:)) ?? .system
        self.colorScheme = storedScheme

        let stored = UserDefaults.standard.string(forKey: "feeli-tts-voice")
        let validVoices = [Constants.Voice.female, Constants.Voice.male]
        self.selectedVoice = (stored != nil && validVoices.contains(stored!)) ? stored! : Constants.Voice.female
    }

    // MARK: - Usage Tracking
    func recordTap(categoryId: String, buttonLabel: String, isMyWord: Bool, context: ModelContext) {
        let event = UsageEventModel(categoryId: categoryId, buttonLabel: buttonLabel, isMyWord: isMyWord)
        context.insert(event)
        try? context.save()
    }

    func incrementTapCount(for word: MyWordModel, context: ModelContext) {
        word.tapCount += 1
        try? context.save()
    }

    // MARK: - Settings persistence
    func saveLastCategory(_ categoryId: String, context: ModelContext) {
        activeCategory = categoryId
        let descriptor = FetchDescriptor<UserSettingsModel>()
        if let settings = try? context.fetch(descriptor).first {
            settings.lastCategoryId = categoryId
        } else {
            let settings = UserSettingsModel(selectedVoice: selectedVoice, lastCategoryId: categoryId)
            context.insert(settings)
        }
        try? context.save()
    }

    func loadLastCategory(context: ModelContext) {
        let descriptor = FetchDescriptor<UserSettingsModel>()
        if let settings = try? context.fetch(descriptor).first {
            activeCategory = settings.lastCategoryId
            // Voice is managed entirely via UserDefaults (read in init, written in didSet).
            // Do NOT load voice from DB here — UserSettingsModel.selectedVoice is never
            // updated when the user changes voice, so reading it would overwrite the
            // correct UserDefaults value and cause the voice to reset.
        }
    }
}
