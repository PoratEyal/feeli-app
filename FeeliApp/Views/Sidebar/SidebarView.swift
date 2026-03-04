import SwiftUI
import SwiftData

// MARK: - Button style: spring scale only (no colour change on press)

private struct SidebarCardButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.94 : 1.0)
            .animation(.spring(response: 0.22, dampingFraction: 0.65), value: configuration.isPressed)
    }
}

// MARK: - View

struct SidebarView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.modelContext) private var modelContext
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    @Binding var preferredCompactColumn: NavigationSplitViewColumn
    @State private var showSettings = false

    @Query private var myWords: [MyWordModel]

    private let columns = [GridItem(.flexible())]
    private let searchColumns = [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)]

    var body: some View {
        @Bindable var bindable = store

        ScrollView {
            // iPhone only: show search results inline when query is active.
            // On iPad the detail column (CardGridView) always handles search results.
            if !store.searchQuery.isEmpty && UIDevice.current.userInterfaceIdiom == .phone {
                inlineSearchContent
            } else {
                LazyVGrid(columns: columns, spacing: 10) {
                    categoryCard(id: "my-words", icon: "⭐️", name: "המילים שלי", description: "מותאם אישית")
                    ForEach(allCategories) { cat in
                        categoryCard(id: cat.id, icon: cat.icon, name: cat.name, description: cat.description)
                    }
                }
                .padding(.horizontal, 12)
                .padding(.top, 4)
                .padding(.bottom, 60)
            }
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .searchable(text: $bindable.searchQuery, prompt: "חיפוש...")
        .autocorrectionDisabled()
        .toolbar {
            ToolbarItem(placement: .principal) { wordmark }
            ToolbarItem(placement: .navigationBarLeading) {
                Button { showSettings = true } label: {
                    Image(systemName: "gearshape")
                        .font(.system(size: 18, weight: .medium))
                }
            }
        }
        .sheet(isPresented: $showSettings) { SettingsView() }
        .onAppear { store.loadLastCategory(context: modelContext) }
    }

    // MARK: - Inline search results (iPhone / compact only)

    @ViewBuilder
    private var inlineSearchContent: some View {
        let results = searchResults
        if results.isEmpty {
            VStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 34))
                    .foregroundStyle(.tertiary)
                Text("אין תוצאות")
                    .feeFont(.semiBold, size: 16)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 60)
        } else {
            LazyVGrid(columns: searchColumns, spacing: 10) {
                ForEach(Array(results.enumerated()), id: \.offset) { index, item in
                    EmojiCardView(
                        emoji: item.emoji,
                        label: item.label,
                        color: cardColors.color(for: index),
                        onTap: {
                            store.tts.speak(text: item.speech, voice: store.selectedVoice)
                            store.recordTap(categoryId: "search", buttonLabel: item.label,
                                            isMyWord: false, context: modelContext)
                        },
                        onAppear: {
                            store.tts.preload(text: item.speech, voice: store.selectedVoice)
                        }
                    )
                }
            }
            .padding(.horizontal, 12)
            .padding(.top, 8)
            .padding(.bottom, 60)
        }
    }

    // MARK: - Search results computation

    private var searchResults: [SearchResultItem] {
        let q = store.searchQuery.lowercased().trimmingCharacters(in: .whitespaces)
        guard !q.isEmpty else { return [] }

        var results: [SearchResultItem] = []

        for cat in allCategories {
            for btn in cat.buttons {
                let label  = getGenderedText(btn.label,  isFemale: store.isFemale)
                let speech = getGenderedText(btn.speech, isFemale: store.isFemale)
                if label.lowercased().contains(q) || btn.emoji.contains(q) {
                    results.append(SearchResultItem(emoji: btn.emoji, label: label, speech: speech))
                }
            }
        }

        for word in myWords {
            if word.label.lowercased().contains(q) || word.emoji.contains(q) {
                results.append(SearchResultItem(emoji: word.emoji, label: word.label, speech: word.speech))
            }
        }

        return results
    }

    // MARK: - Category card

    @ViewBuilder
    private func categoryCard(id: String, icon: String, name: String, description: String) -> some View {
        let isSelected = store.activeCategory == id

        Button {
            store.activeCategory = id
            store.saveLastCategory(id, context: modelContext)
            preferredCompactColumn = .detail
        } label: {
            HStack(spacing: 10) {
                Text(icon)
                    .font(.system(size: 42))
                    .frame(width: 52)

                VStack(alignment: .leading, spacing: 2) {
                    Text(name)
                        .feeFont(.semiBold, size: 14, relativeTo: .headline)
                        .foregroundStyle(Color.primary)
                        .lineLimit(2)
                        .minimumScaleFactor(0.8)

                    Text(description)
                        .feeFont(.regular, size: 11, relativeTo: .caption)
                        .foregroundStyle(Color.secondary)
                        .lineLimit(1)
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.left")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Color.secondary.opacity(0.6))
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity, minHeight: 70)
            .contentShape(RoundedRectangle(cornerRadius: 18))
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .glassEffect(Glass.regular, in: RoundedRectangle(cornerRadius: 18))
        }
        .buttonStyle(SidebarCardButtonStyle())
        .accessibilityLabel("\(name), \(description)")
        .accessibilityAddTraits(isSelected ? [.isSelected, .isButton] : .isButton)
    }

    // MARK: - Logo

    private var wordmark: some View {
        Image("feeli-logo")
            .resizable()
            .scaledToFit()
            .frame(height: 32)
            .padding(.top, 8)
            .padding(.bottom, 4)
            .accessibilityLabel("Feeli")
    }
}
