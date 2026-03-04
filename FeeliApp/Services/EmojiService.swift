import Foundation

actor EmojiService {
    private let api: APIClient

    init(api: APIClient) {
        self.api = api
    }

    func suggest(for word: String) async throws -> String {
        try await api.fetchEmoji(for: word)
    }
}
