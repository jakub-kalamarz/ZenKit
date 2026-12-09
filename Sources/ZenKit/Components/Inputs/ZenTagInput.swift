import SwiftUI

public struct ZenTagInput: View {
    @Environment(\.zenContainerCornerRadius) private var parentCornerRadius
    @State private var inputText: String = ""
    @FocusState private var isFocused: Bool
    @Environment(\.zenHapticsOverride) private var hapticsOverride
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @Binding private var tags: [String]
    private let prompt: String
    private let onSubmit: ((String) -> Bool)?

    public init(
        tags: Binding<[String]>,
        prompt: String = "Add tag...",
        onSubmit: ((String) -> Bool)? = nil
    ) {
        _tags = tags
        self.prompt = prompt
        self.onSubmit = onSubmit
    }

    public var body: some View {
        #if DEBUG
        #endif
        let theme = ZenTheme.current
        let cornerRadius = theme.resolvedCornerRadius(for: .nestedControl, parentRadius: parentCornerRadius)
        let controlStyle = ZenControlSurfaceStyle.field(theme: theme)
        let borderColor = isFocused
            ? theme.resolvedColors.focusRing.color
            : controlStyle.borderColor

        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: ZenSpacing.xSmall) {
                ForEach(tags, id: \.self) { tag in
                    ZenBadge(LocalizedStringKey(tag)) {
                        removeTag(tag)
                    }
                    .transition(.scale(scale: 0.8).combined(with: .opacity))
                }

                TextField(prompt, text: $inputText)
                    .font(.zenIntro)
                    .foregroundStyle(Color.zenTextPrimary)
                    .textFieldStyle(.plain)
                    .focused($isFocused)
                    .onSubmit {
                        submitTag()
                    }
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 12)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(minHeight: theme.resolvedMetrics.controlHeight)
        .background(controlStyle.backgroundColor)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .strokeBorder(borderColor, lineWidth: controlStyle.borderWidth)
        )
        .zenControlSurfaceShadow()
        .contentShape(Rectangle())
        .onTapGesture {
            isFocused = true
        }
        .animation(.easeInOut(duration: 0.15), value: isFocused)
        .animation(ZenMotionPolicy.animation(.zenSnappy, reduceMotion: reduceMotion), value: tags)
    }

    private func submitTag() {
        let trimmed = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        if (onSubmit?(trimmed) ?? true) && !tags.contains(trimmed) {
            tags.append(trimmed)
            ZenHapticEngine.perform(.selectionChange, haptics: hapticsOverride)
        }

        inputText = ""
    }

    private func removeTag(_ tag: String) {
        tags.removeAll { $0 == tag }
        ZenHapticEngine.perform(.buttonPress, haptics: hapticsOverride)
    }
}

private struct ZenTagInputPreview: View {
    @State private var tags: [String] = ["SwiftUI", "Design", "ZenKit"]

    var body: some View {
        VStack(alignment: .leading, spacing: ZenSpacing.medium) {
            Text("Tags")
                .font(.zen(.body2, weight: .medium))
                .foregroundStyle(Color.zenTextPrimary)

            ZenTagInput(tags: $tags, prompt: "Add tag...")

            Text("Type a tag name and press Return to add. Tap \u{00D7} to remove.")
                .font(.zenGroup)
                .foregroundStyle(Color.zenTextMuted)
        }
        .padding()
        .background(Color.zenBackground)
    }
}

#Preview {
    ZenTagInputPreview()
}
