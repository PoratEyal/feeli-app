import SwiftUI
import SwiftData

struct CardGridView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.modelContext) private var modelContext
    @Query private var myWords: [MyWordModel]

    @State private var showAddWord = false

    private var isMyWords: Bool { store.activeCategory == "my-words" }

    private var currentCategory: Category? {
        allCategories.first { $0.id == store.activeCategory }
    }

    private let columns = [GridItem(.adaptive(minimum: 150, maximum: 240), spacing: 14)]

    var body: some View {
        Group {
            if !store.searchQuery.isEmpty {
                searchResultsContent
            } else if isMyWords {
                myWordsContent
            } else {
                categoryContent
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(
            !store.searchQuery.isEmpty ? "תוצאות חיפוש" :
            isMyWords ? "המילים שלי" : (currentCategory?.name ?? "")
        )
        .navigationBarTitleDisplayMode(.inline)
        // ── Offline / TTS error banner ───────────────────────
        .overlay(alignment: .bottom) {
            if store.tts.speakFailed {
                HStack(spacing: 8) {
                    Image(systemName: "wifi.slash")
                    Text("אין חיבור לאינטרנט — לא ניתן להשמיע")
                        .feeFont(.semiBold, size: 14, relativeTo: .body)
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(.ultraThinMaterial.opacity(0), in: Capsule())
                .background(Color.black.opacity(0.75), in: Capsule())
                .padding(.bottom, 24)
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .animation(.spring(response: 0.35, dampingFraction: 0.8), value: store.tts.speakFailed)
            }
        }
        // ── My Words toolbar: + button ───────────────────────
        .toolbar {
            if isMyWords {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showAddWord = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                            .foregroundStyle(.pink)
                    }
                    .accessibilityLabel("הוסף מילה")
                }
            }
        }
        .sheet(isPresented: $showAddWord) {
            AddWordSheet()
        }
    }

    // MARK: - Search results (iPad / regular width)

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

    @ViewBuilder
    private var searchResultsContent: some View {
        let results = searchResults
        if results.isEmpty {
            ContentUnavailableView(
                "אין תוצאות",
                systemImage: "magnifyingglass",
                description: Text("לא נמצאו מילים עבור \"\(store.searchQuery)\"")
            )
        } else {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 14) {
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
                .padding(16)
            }
        }
    }

    // MARK: - Category grid

    @ViewBuilder
    private var categoryContent: some View {
        let buttons = currentCategory?.buttons ?? []
        ScrollView {
            LazyVGrid(columns: columns, spacing: 14) {
                ForEach(Array(buttons.enumerated()), id: \.offset) { index, button in
                    let color  = cardColors.color(for: index)
                    let label  = getGenderedText(button.label,  isFemale: store.isFemale)
                    let speech = getGenderedText(button.speech, isFemale: store.isFemale)

                    EmojiCardView(
                        emoji: button.emoji,
                        label: label,
                        color: color,
                        onTap: {
                            store.tts.speak(text: speech, voice: store.selectedVoice)
                            store.recordTap(
                                categoryId: store.activeCategory,
                                buttonLabel: label,
                                isMyWord: false,
                                context: modelContext
                            )
                        },
                        onAppear: {
                            store.tts.preload(text: speech, voice: store.selectedVoice)
                        }
                    )
                }
            }
            .padding(16)
        }
    }

    // MARK: - My Words grid

    @ViewBuilder
    private var myWordsContent: some View {
        if myWords.isEmpty {
            ContentUnavailableView {
                Label("אין מילים עדיין", systemImage: "star")
            } description: {
                Text(store.isFemale
                     ? "הוסיפי מילה או משפט ונגלה לך אמוג'י מתאים"
                     : "הוסף מילה או משפט ונגלה לך אמוג'י מתאים")
            } actions: {
                Button(store.isFemale ? "הוסיפי מילה ראשונה" : "הוסף מילה ראשונה") {
                    showAddWord = true
                }
                .buttonStyle(.borderedProminent)
                .tint(.pink)
                .controlSize(.large)
            }
        } else {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(Array(myWords.enumerated()), id: \.element.id) { index, word in
                        let color = cardColors.color(for: index)
                        EmojiCardView(
                            emoji: word.emoji,
                            label: word.label,
                            color: color,
                            onTap: {
                                store.tts.speak(text: word.speech, voice: store.selectedVoice)
                                store.incrementTapCount(for: word, context: modelContext)
                                store.recordTap(
                                    categoryId: "my-words",
                                    buttonLabel: word.label,
                                    isMyWord: true,
                                    context: modelContext
                                )
                            },
                            onAppear: {
                                store.tts.preload(text: word.speech, voice: store.selectedVoice)
                            }
                        )
                        // Long-press → delete (standard iOS pattern)
                        .contextMenu {
                            Button(role: .destructive) {
                                modelContext.delete(word)
                                try? modelContext.save()
                            } label: {
                                Label("מחק", systemImage: "trash")
                            }
                        }
                    }
                }
                .padding(16)
            }
        }
    }
}
