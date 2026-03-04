import SwiftUI

struct VoiceSelectorView: View {
    @Environment(AppStore.self) private var store

    var body: some View {
        VStack(spacing: 8) {
            Text("קול")
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 8) {
                voiceButton(emoji: "👩", label: "בת", voice: Constants.Voice.female)
                voiceButton(emoji: "👦", label: "בן", voice: Constants.Voice.male)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
    }

    private func voiceButton(emoji: String, label: String, voice: String) -> some View {
        let isSelected = store.selectedVoice == voice
        return Button {
            store.setVoice(voice)
        } label: {
            VStack(spacing: 4) {
                Text(emoji).font(.title2)
                Text(label)
                    .font(.caption)
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? Color.pink.opacity(0.15) : Color(.systemBackground).opacity(0.01))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(isSelected ? Color.pink : Color(.separator), lineWidth: 1.5)
                    )
            )
            .foregroundStyle(isSelected ? .pink : .secondary)
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.15), value: isSelected)
        .accessibilityLabel(label)
        .accessibilityAddTraits(isSelected ? [.isSelected, .isButton] : .isButton)
    }
}
