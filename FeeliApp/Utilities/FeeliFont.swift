import SwiftUI
import UIKit
import CoreText

// MARK: - Font registration + SwiftUI helpers

enum FeeliFont {

    enum Weight {
        case regular, semiBold, bold

        var postScriptName: String {
            switch self {
            case .regular:  return "Heebo-Regular"
            case .semiBold: return "Heebo-SemiBold"
            case .bold:     return "Heebo-Bold"
            }
        }
    }

    // MARK: Register bundled TTF files with Core Text (called once at launch)
    static func register() {
        for weight in [Weight.regular, .semiBold, .bold] {
            guard let url = Bundle.main.url(
                forResource: weight.postScriptName, withExtension: "ttf"
            ) else {
                print("FeeliFont: \(weight.postScriptName).ttf missing from bundle")
                continue
            }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }

    // MARK: Configure UINavigationBar to use Heebo
    // Safe to call from any thread — dispatches UIKit work to the main queue.
    static func configureNavigationBar() {
        DispatchQueue.main.async {
            let titleFont = UIFont(name: Weight.bold.postScriptName, size: 17)
                ?? UIFont.boldSystemFont(ofSize: 17)
            let largeTitleFont = UIFont(name: Weight.bold.postScriptName, size: 34)
                ?? UIFont.boldSystemFont(ofSize: 34)

            let standard = UINavigationBarAppearance()
            standard.configureWithDefaultBackground()
            standard.titleTextAttributes      = [.font: titleFont]
            standard.largeTitleTextAttributes = [.font: largeTitleFont]

            let transparent = UINavigationBarAppearance()
            transparent.configureWithTransparentBackground()
            transparent.titleTextAttributes      = [.font: titleFont]
            transparent.largeTitleTextAttributes = [.font: largeTitleFont]

            UINavigationBar.appearance().standardAppearance   = standard
            UINavigationBar.appearance().compactAppearance    = standard
            UINavigationBar.appearance().scrollEdgeAppearance = transparent
        }
    }

    // MARK: SwiftUI Font helpers
    static func font(_ weight: Weight = .regular, size: CGFloat) -> Font {
        Font.custom(weight.postScriptName, size: size)
    }

    static func font(_ weight: Weight = .regular, size: CGFloat, relativeTo style: Font.TextStyle) -> Font {
        Font.custom(weight.postScriptName, size: size, relativeTo: style)
    }
}

// MARK: - Convenient View modifier

extension View {
    /// Apply Heebo at a given size. Respects Dynamic Type via `relativeTo`.
    func feeFont(_ weight: FeeliFont.Weight = .regular, size: CGFloat, relativeTo style: Font.TextStyle = .body) -> some View {
        self.font(FeeliFont.font(weight, size: size, relativeTo: style))
    }
}
