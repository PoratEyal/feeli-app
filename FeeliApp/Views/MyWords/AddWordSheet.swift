import SwiftUI
import SwiftData

struct AddWordSheet: View {
    @Environment(AppStore.self) private var store
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var word: String = ""
    @State private var suggestedEmoji: String? = nil
    @State private var isLoading = false
    @State private var errorMessage: String? = nil
    @State private var sheetDetent: PresentationDetent = .height(240)

    private let smallDetent: PresentationDetent = .height(240)
    private let largeDetent: PresentationDetent = .height(460)

    private var canSave: Bool { suggestedEmoji != nil && !word.trimmingCharacters(in: .whitespaces).isEmpty }
    private var canSearch: Bool { !word.trimmingCharacters(in: .whitespaces).isEmpty && !isLoading }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // ── Emoji preview circle ───────────────────────
                emojiPreview

                // ── Text field ─────────────────────────────────
                TextField(text: $word,
                          prompt: Text("למשל: אוטו, רוצה לשחק...")
                              .foregroundStyle(Color(.label).opacity(0.45))) {
                    EmptyView()
                }
                .feeFont(.regular, size: 18, relativeTo: .body)
                .multilineTextAlignment(.leading)
                .submitLabel(.search)
                .onSubmit { if canSearch { findEmoji() } }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 14)
                    .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14))
                    .padding(.horizontal, 20)

                // Inline error
                if let error = errorMessage {
                    Text(error)
                        .feeFont(.regular, size: 13, relativeTo: .footnote)
                        .foregroundStyle(.red)
                        .padding(.horizontal, 24)
                        .padding(.top, 8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                // ── Action buttons ─────────────────────────────
                actionButtons
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 32)
            }
            .onChange(of: word) {
                if suggestedEmoji != nil {
                    withAnimation { suggestedEmoji = nil }
                    errorMessage = nil
                }
                withAnimation { sheetDetent = smallDetent }
            }
            .navigationTitle("הוסף מילה")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .symbolRenderingMode(.hierarchical)
                            .foregroundStyle(.secondary)
                            .font(.title3)
                    }
                }
            }
        }
        .presentationDetents([smallDetent, largeDetent], selection: $sheetDetent)
        .presentationDragIndicator(.visible)
        .presentationCornerRadius(28)
        .environment(\.layoutDirection, .rightToLeft)
    }

    // MARK: - Emoji preview

    @ViewBuilder
    private var emojiPreview: some View {
        if let emoji = suggestedEmoji {
            ZStack {
                Circle()
                    .fill(Color(.secondarySystemBackground))
                    .frame(width: 112, height: 112)
                Text(emoji)
                    .font(.system(size: 68))
            }
            .padding(.top, 28)
            .padding(.bottom, 24)
            .transition(.scale.combined(with: .opacity))
            .animation(.spring(response: 0.35, dampingFraction: 0.65), value: suggestedEmoji)
        }
    }

    // MARK: - Action buttons

    @ViewBuilder
    private var actionButtons: some View {
        VStack(spacing: 10) {
            if canSave {
                // ── Save ───────────────────────────────────────
                Button(action: save) {
                    Text("שמור")
                        .feeFont(.bold, size: 18, relativeTo: .headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(.pink, in: RoundedRectangle(cornerRadius: 16))
                        .foregroundStyle(.white)
                }
                .buttonStyle(.plain)
                .transition(.scale.combined(with: .opacity))

                // Secondary: try again
                Button("חפש אמוג'י אחר") {
                    suggestedEmoji = nil
                    findEmoji()
                }
                .feeFont(.regular, size: 15, relativeTo: .subheadline)
                .foregroundStyle(.secondary)
                .transition(.opacity)
            } else {
                // ── Find emoji ─────────────────────────────────
                Button(action: findEmoji) {
                    Group {
                        if isLoading {
                            HStack(spacing: 10) {
                                ProgressView().tint(.white)
                                Text("מחפש אמוג'י מתאים...")
                                    .feeFont(.bold, size: 18, relativeTo: .headline)
                            }
                        } else {
                            Text("מצא אמוג'י")
                                .feeFont(.bold, size: 18, relativeTo: .headline)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        canSearch || isLoading ? Color.pink : Color(.systemGray4),
                        in: RoundedRectangle(cornerRadius: 16)
                    )
                    .foregroundStyle(.white)
                }
                .buttonStyle(.plain)
                .disabled(!canSearch && !isLoading)
            }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: canSave)
    }

    // MARK: - Logic

    private func findEmoji() {
        let trimmed = word.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        errorMessage = nil
        isLoading = true
        Task {
            do {
                let emoji = try await store.emojiService.suggest(for: trimmed)
                await MainActor.run {
                    withAnimation { suggestedEmoji = emoji }
                    withAnimation { sheetDetent = largeDetent }
                    isLoading = false
                }
            } catch {
                await MainActor.run {
                    errorMessage = error.localizedDescription
                    isLoading = false
                }
            }
        }
    }

    private func save() {
        guard let emoji = suggestedEmoji else { return }
        let trimmed = word.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        let newWord = MyWordModel(label: trimmed, speech: trimmed, emoji: emoji)
        modelContext.insert(newWord)
        try? modelContext.save()
        dismiss()
    }
}
