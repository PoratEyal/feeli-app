import Foundation

enum FeeliError: LocalizedError {
    case ttsUnavailable
    case ttsInvalidAudio
    case emojiLookupFailed

    var errorDescription: String? {
        switch self {
        case .ttsUnavailable:    return "שירות הדיבור אינו זמין"
        case .ttsInvalidAudio:   return "שגיאה בקובץ השמע"
        case .emojiLookupFailed: return "לא ניתן למצוא אמוג'י"
        }
    }
}

actor APIClient {
    private let session: URLSession
    let baseURL: URL

    init(baseURL: URL = Constants.backendBaseURL) {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 15
        config.timeoutIntervalForResource = 30
        self.session = URLSession(configuration: config)
        self.baseURL = baseURL
    }

    /// GET /api/tts?text=...&voice=... → MP3 Data
    func fetchTTS(text: String, voice: String) async throws -> Data {
        var components = URLComponents(
            url: baseURL.appendingPathComponent("api/tts"),
            resolvingAgainstBaseURL: false
        )!
        components.queryItems = [
            URLQueryItem(name: "text", value: text),
            URLQueryItem(name: "voice", value: voice),
        ]
        guard let url = components.url else { throw FeeliError.ttsUnavailable }
        let (data, response) = try await session.data(from: url)
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw FeeliError.ttsUnavailable
        }
        guard data.count >= 100 else { throw FeeliError.ttsInvalidAudio }
        return data
    }

    /// POST /api/emoji  body: {"word":"…"} → single emoji character
    func fetchEmoji(for word: String) async throws -> String {
        var request = URLRequest(url: baseURL.appendingPathComponent("api/emoji"))
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(["word": word])
        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw FeeliError.emojiLookupFailed
        }
        let decoded = try JSONDecoder().decode([String: String].self, from: data)
        return decoded["emoji"] ?? "❓"
    }
}
