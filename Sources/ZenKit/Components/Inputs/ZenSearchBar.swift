import SwiftUI

public struct ZenSearchBar: View {
    @Environment(\.zenContainerCornerRadius) private var parentCornerRadius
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
        #if DEBUG
        #endif
        let theme = ZenTheme.current
        let cornerRadius = theme.resolvedCornerRadius(for: .nestedControl, parentRadius: parentCornerRadius)
        let controlStyle = ZenControlSurfaceStyle.searchField(theme: theme)

        HStack(spacing: ZenSpacing.small) {
            ZenIcon(icon: .magnifyingglass, size: 15)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(Color.zenTextMuted)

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
                }
                .buttonStyle(.plain)
                .transition(.scale(scale: 0.6).combined(with: .opacity))
            }
        }
        .animation(ZenMotionPolicy.animation(.zenQuick, reduceMotion: reduceMotion), value: text.isEmpty)
        .animation(ZenMotionPolicy.animation(.zenQuick, reduceMotion: reduceMotion), value: isFocused)
        .padding(.vertical, 8)
        .padding(.horizontal, 14)
        .frame(maxWidth: .infinity)
        .frame(minHeight: theme.resolvedMetrics.controlHeight)
        .background(controlStyle.backgroundColor)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .strokeBorder(borderColor(theme: theme, controlStyle: controlStyle), lineWidth: borderWidth(controlStyle: controlStyle))
        )
        .zenControlSurfaceShadow()
        .contentShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .onTapGesture {
            isFocused = true
        }
        .onAppear {
            if focusOnAppear {
                isFocused = true
            }
        }
    }

    private func borderWidth(controlStyle: ZenControlSurfaceStyle) -> CGFloat {
        isFocused ? 1 : controlStyle.borderWidth
    }

    private func borderColor(theme: ZenTheme, controlStyle: ZenControlSurfaceStyle) -> Color {
        if isFocused {
            return theme.resolvedColors.focusRing.color
        }
        return controlStyle.borderColor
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
