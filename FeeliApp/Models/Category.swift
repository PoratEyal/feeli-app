import SwiftUI

struct Category: Identifiable {
    let id: String
    let name: String
    let description: String
    let icon: String
    let color: Color
    let buttons: [ButtonItem]
}
