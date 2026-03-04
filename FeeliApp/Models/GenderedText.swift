import Foundation

/// Represents text that may differ between masculine and feminine forms.
/// Maps to TypeScript's `string | { m: string; f: string }`.
enum GenderedText: Hashable {
    case neutral(String)
    case gendered(masculine: String, feminine: String)
}

extension GenderedText: Codable {
    private struct GenderedPair: Codable {
        let m: String
        let f: String
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let plain = try? container.decode(String.self) {
            self = .neutral(plain)
        } else {
            let pair = try container.decode(GenderedPair.self)
            self = .gendered(masculine: pair.m, feminine: pair.f)
        }
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .neutral(let text):
            try container.encode(text)
        case .gendered(let m, let f):
            try container.encode(GenderedPair(m: m, f: f))
        }
    }
}
