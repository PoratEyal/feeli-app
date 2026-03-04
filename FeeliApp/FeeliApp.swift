import SwiftUI
import SwiftData
// import Clarity  // Temporarily disabled – incompatible with iOS 26 simulator rendering

@main
struct FeeliApp: App {
    @State private var store = AppStore()

    init() {
        FeeliFont.register()
        FeeliFont.configureNavigationBar()
        // let clarityConfig = ClarityConfig(projectId: "vmhf90tw9p")
        // ClaritySDK.initialize(config: clarityConfig)
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .modelContainer(for: [
                    MyWordModel.self,
                    UsageEventModel.self,
                    UserSettingsModel.self,
                ])
                .environment(store)
                .environment(\.layoutDirection, .rightToLeft)
                .environment(\.locale, Locale(identifier: "he"))
        }
    }
}
