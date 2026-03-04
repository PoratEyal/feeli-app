import SwiftUI

struct RootView: View {
    @Environment(AppStore.self) private var store

    @State private var columnVisibility   = NavigationSplitViewVisibility.automatic
    // preferredCompactColumn drives navigation on iPhone:
    // .sidebar = show the category picker; .detail = show the word grid
    @State private var preferredCompactColumn = NavigationSplitViewColumn.sidebar

    var body: some View {
        NavigationSplitView(
            columnVisibility: $columnVisibility,
            preferredCompactColumn: $preferredCompactColumn
        ) {
            SidebarView(preferredCompactColumn: $preferredCompactColumn)
        } detail: {
            CardGridView()
        }
        .navigationSplitViewStyle(.balanced)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(store.colorScheme.colorScheme)
    }
}
