import Foundation

enum Constants {
    /// Base URL of the Vercel-hosted Next.js backend. Update if redeployed.
    static let backendBaseURL = URL(string: "https://feeli.vercel.app")!

    enum Voice {
        static let female = "he-IL-Wavenet-A"
        static let male   = "he-IL-Wavenet-B"
    }
}
