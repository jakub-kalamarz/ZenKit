import SwiftUI

public struct ZenSearchBar: View {
    @FocusState private var isFocused: Bool
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let prompt: LocalizedStringKey
    private let focusOnAppear: Bool
    @Binding private var text: String

    public init(text: Binding<String>, prompt: LocalizedStringKey = "Search", focusOnAppear: Bool = false) {
        _text = text
        self.prompt = prompt
        self.focusOnAppear = focusOnAppear
    }

    public var body: some View {
        let theme = ZenTheme.current
        let controlStyle = ZenControlSurfaceStyle.searchField(theme: theme)

        HStack(spacing: ZenSpacing.small) {
            ZenIcon(icon: .magnifyingglass, size: 15)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(isFocused ? Color.zenTextPrimary : Color.zenTextMuted)

            TextField(prompt, text: $text)
                .font(.zenBody2)
                .foregroundStyle(Color.zenTextPrimary)
                .textFieldStyle(.plain)
                .focused($isFocused)
                .submitLabel(.search)

            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    ZenIcon(icon: .xmarkCircleFill, size: 15)
                        .foregroundStyle(Color.zenTextMuted)
                        .frame(width: 24, height: 24)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Clear")
                .transition(.scale(scale: 0.6).combined(with: .opacity))
            }
        }
        .animation(ZenMotionPolicy.animation(.zenQuick, reduceMotion: reduceMotion), value: text.isEmpty)
        .padding(.vertical, 8)
        .padding(.horizontal, 14)
        .zenInputChrome(
            style: controlStyle,
            state: .normal,
            isFocused: isFocused
        ) {
            isFocused = true
        }
        .onAppear {
            if focusOnAppear {
                isFocused = true
            }
        }
    }
}

private struct ZenSearchBarPreview: View {
    @State private var query = ""

    var body: some View {
        VStack(spacing: ZenSpacing.small) {
            ZenSearchBar(text: $query)
            ZenSearchBar(text: $query, prompt: "Search members…")
            if !query.isEmpty {
                Text("Searching for: \(query)")
                    .font(.zenGroup)
                    .foregroundStyle(Color.zenTextMuted)
            }
        }
        .padding()
        .background(Color.zenBackground)
    }
}

#Preview {
    ZenSearchBarPreview()
}
