import SwiftUI

struct SettingsView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    themeSection
                    voiceSection
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
            .navigationTitle("הגדרות")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("סגור") { dismiss() }
                        .feeFont(.semiBold, size: 16)
                }
            }
        }
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
        .presentationCornerRadius(28)
        .environment(\.layoutDirection, .rightToLeft)
    }

    // MARK: - Theme section

    private var themeSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("מראה")
                .feeFont(.semiBold, size: 13, relativeTo: .footnote)
                .foregroundStyle(.secondary)
                .padding(.leading, 4)

            HStack(spacing: 12) {
                ForEach(AppColorScheme.allCases, id: \.self) { scheme in
                    themeButton(scheme)
                }
            }
        }
    }

    @ViewBuilder
    private func themeButton(_ scheme: AppColorScheme) -> some View {
        let isSelected = store.colorScheme == scheme

        let tintColor: Color = switch scheme {
        case .light:  .yellow
        case .dark:   .indigo
        case .system: .blue
        }

        Button { store.setColorScheme(scheme) } label: {
            HStack(spacing: 6) {
                Image(systemName: scheme.icon)
                    .font(.system(size: 15, weight: .medium))
                Text(scheme.label)
                    .feeFont(.semiBold, size: 14, relativeTo: .subheadline)
            }
            .foregroundStyle(isSelected ? .white : .primary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .glassEffect(
                isSelected
                    ? Glass.regular.tint(tintColor).interactive()
                    : Glass.regular.interactive(),
                in: RoundedRectangle(cornerRadius: 12)
            )
        }
        .buttonStyle(.plain)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isSelected)
        .accessibilityLabel(scheme.label)
        .accessibilityAddTraits(isSelected ? [.isSelected, .isButton] : .isButton)
    }

    // MARK: - Voice section

    private var voiceSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Section label
            Text("קול")
                .feeFont(.semiBold, size: 13, relativeTo: .footnote)
                .foregroundStyle(.secondary)
                .padding(.leading, 4)

            // Two large voice picker buttons
            HStack(spacing: 12) {
                voiceButton(
                    emoji: "👩",
                    name: "בת",
                    subtitle: "קול נשי",
                    voice: Constants.Voice.female
                )
                voiceButton(
                    emoji: "👦",
                    name: "בן",
                    subtitle: "קול גברי",
                    voice: Constants.Voice.male
                )
            }
        }
    }

    // MARK: - Voice button

    @ViewBuilder
    private func voiceButton(
        emoji: String,
        name: String,
        subtitle: String,
        voice: String
    ) -> some View {
        let isSelected = store.selectedVoice == voice

        Button { store.setVoice(voice) } label: {
            VStack(spacing: 6) {
                Text(emoji)
                    .font(.system(size: 44))
                Text(name)
                    .feeFont(.bold, size: 18, relativeTo: .headline)
                    .foregroundStyle(isSelected ? .white : .primary)
                Text(subtitle)
                    .feeFont(.regular, size: 12, relativeTo: .caption)
                    .foregroundStyle(isSelected ? .white.opacity(0.8) : .secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 22)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .glassEffect(
                isSelected
                    ? Glass.regular.tint(.pink).interactive()
                    : Glass.regular.interactive(),
                in: RoundedRectangle(cornerRadius: 20)
            )
        }
        .buttonStyle(.plain)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isSelected)
        .accessibilityLabel(name)
        .accessibilityAddTraits(isSelected ? [.isSelected, .isButton] : .isButton)
    }
}
