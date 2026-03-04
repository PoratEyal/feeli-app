import AVFoundation
import Foundation

@MainActor
@Observable
final class TTSService {
    nonisolated private let api: APIClient
    /// Cache: cacheKey -> MP3 Data. Max 30 entries, FIFO eviction.
    private var cache: [String: Data] = [:]
    private let maxCacheEntries = 30
    private var player: AVAudioPlayer?

    /// Set to true when a speak() call fails after all retries (e.g. no internet).
    /// Views observe this to show an error banner.
    var speakFailed = false

    init(api: APIClient) {
        self.api = api
    }

    /// Clear the entire cache. Call when the selected voice changes.
    func clearCache() {
        cache.removeAll()
    }

    /// Play text immediately. Uses cache if available, otherwise fetches then plays.
    func speak(text: String, voice: String) {
        let trimmed = text.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        let key = cacheKey(trimmed, voice)

        if let cached = cache[key] {
            play(data: cached, key: key)
            return
        }
        Task {
            await fetchAndPlay(text: trimmed, voice: voice, key: key)
        }
    }

    /// Fetch and cache without playing. Call on card appear.
    func preload(text: String, voice: String) {
        let trimmed = text.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        let key = cacheKey(trimmed, voice)
        guard cache[key] == nil else { return }
        Task {
            await fetchAndCache(text: trimmed, voice: voice, key: key)
        }
    }

    // MARK: - Private

    private func cacheKey(_ text: String, _ voice: String) -> String {
        "\(text)|\(voice)"
    }

    private func evictIfNeeded() {
        if cache.count >= maxCacheEntries, let firstKey = cache.keys.first {
            cache.removeValue(forKey: firstKey)
        }
    }

    /// Network fetch + retry. Suspends MainActor during await (releases thread to URLSession).
    private func fetchAndCache(text: String, voice: String, key: String, retries: Int = 2) async {
        do {
            let data = try await api.fetchTTS(text: text, voice: voice)
            evictIfNeeded()
            cache[key] = data
        } catch {
            if retries > 0 {
                try? await Task.sleep(for: .milliseconds(500))
                await fetchAndCache(text: text, voice: voice, key: key, retries: retries - 1)
            }
        }
    }

    private func fetchAndPlay(text: String, voice: String, key: String) async {
        await fetchAndCache(text: text, voice: voice, key: key)
        if let data = cache[key] {
            speakFailed = false
            play(data: data, key: key)
        } else {
            // All retries exhausted — signal the UI
            speakFailed = true
            // Auto-dismiss the error banner after 3 seconds
            Task {
                try? await Task.sleep(for: .seconds(3))
                speakFailed = false
            }
        }
    }

    private func play(data: Data, key: String) {
        do {
            // .playback ensures audio plays even when device is on silent —
            // critical for an AAC app where the child must hear the word.
            try AVAudioSession.sharedInstance().setCategory(
                .playback,
                mode: .default,
                options: [.duckOthers]
            )
            try AVAudioSession.sharedInstance().setActive(true)
            player = try AVAudioPlayer(data: data, fileTypeHint: AVFileType.mp3.rawValue)
            player?.volume = 1.0
            player?.prepareToPlay()
            player?.play()
        } catch {
            cache.removeValue(forKey: key)
        }
    }
}
