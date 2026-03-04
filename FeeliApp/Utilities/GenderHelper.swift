import Foundation

/// Resolves a GenderedText to a plain string based on the selected gender.
/// Mirrors `getGenderedText()` from `lib/gender.ts`.
func getGenderedText(_ value: GenderedText, isFemale: Bool) -> String {
    switch value {
    case .neutral(let text):
        return text
    case .gendered(let masculine, let feminine):
        return isFemale ? feminine : masculine
    }
}
