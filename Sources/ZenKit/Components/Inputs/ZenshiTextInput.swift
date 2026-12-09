import SwiftUI

public enum ZenTextInputKind {
    case plain
    case secure
}

public enum ZenTextInputAxis {
    case horizontal
    case vertical(ClosedRange<Int>)
}

public enum ZenTextInputKeyboardType: Sendable {
    case `default`
    case decimalPad
    case numberPad
    case url
    case emailAddress
}

public enum ZenControlState {
    case normal
    case focused
    case invalid
    case disabled
}

public struct ZenTextInput: View {
    @Environment(\.zenContainerCornerRadius) private var parentCornerRadius
    @Binding private var text: String
    @FocusState private var isFocused: Bool
    @State private var shakeCount = 0
    @Environment(\.zenHapticsOverride) private var hapticsOverride
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let prompt: LocalizedStringKey
    private let leadingIcon: ZenIconSource?
    private let trailingIcon: ZenIconSource?
    private let kind: ZenTextInputKind
    private let axis: ZenTextInputAxis
    private let state: ZenControlState
    private let message: LocalizedStringKey?
    private let submitLabel: SubmitLabel
    private let keyboardType: ZenTextInputKeyboardType
    private let accessibilityIdentifier: String?
    /// A host that has to move focus itself — a first-run screen that opens with the keyboard up —
    /// passes its own binding; otherwise the field keeps its focus to itself.
    private let externalFocus: FocusState<Bool>.Binding?

    public init(
        text: Binding<String>,
        prompt: LocalizedStringKey,
        leadingIcon: ZenIconSource? = nil,
        trailingIcon: ZenIconSource? = nil,
        leadingIconAsset: String? = nil,
        trailingIconAsset: String? = nil,
        kind: ZenTextInputKind = .plain,
        axis: ZenTextInputAxis = .horizontal,
        state: ZenControlState = .normal,
        message: LocalizedStringKey? = nil,
        submitLabel: SubmitLabel = .done,
        keyboardType: ZenTextInputKeyboardType = .default,
        accessibilityIdentifier: String? = nil,
        isFocused: FocusState<Bool>.Binding? = nil
    ) {
        _text = text
        self.externalFocus = isFocused
        self.prompt = prompt
        self.leadingIcon = leadingIcon ?? leadingIconAsset.map { .asset($0, renderingMode: .template) }
        self.trailingIcon = trailingIcon ?? trailingIconAsset.map { .asset($0, renderingMode: .template) }
        self.kind = kind
        self.axis = axis
        self.state = state
        self.message = message
        self.submitLabel = submitLabel
        self.keyboardType = keyboardType
        self.accessibilityIdentifier = accessibilityIdentifier
    }

    public var body: some View {
        #if DEBUG
        #endif
        let theme = ZenTheme.current
        let cornerRadius = theme.resolvedCornerRadius(for: .nestedControl, parentRadius: parentCornerRadius)
        let controlStyle = ZenControlSurfaceStyle.field(theme: theme)

        VStack(alignment: .leading, spacing: ZenSpacing.xSmall) {
            HStack(spacing: ZenSpacing.small) {
                if let leadingIcon {
                    ZenIcon(source: leadingIcon, size: 15)
                        .font(.zenBody)
                        .foregroundStyle(Color.zenTextMuted)
                        .frame(width: 16, height: 16)
                }

                field
                    .font(.zenIntro)
                    .foregroundStyle(Color.zenTextPrimary)
                    .textFieldStyle(.plain)
                    .disabled(state == .disabled)
                    .modifier(ZenTextInputFocus(external: externalFocus, internal: $isFocused))

                if let trailingIcon {
                    ZenIcon(source: trailingIcon, size: 15)
                        .font(.zenBody)
                        .foregroundStyle(Color.zenTextMuted)
                }
            }
            .padding(.vertical, theme.resolvedMetrics.fieldVerticalPadding)
            .padding(.horizontal, 12)
            .frame(
                maxWidth: .infinity,
                minHeight: minControlHeight(theme: theme),
                maxHeight: maxControlHeight(theme: theme),
                alignment: .leading
            )
            .background(controlStyle.backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(borderColor(controlStyle: controlStyle), lineWidth: controlStyle.borderWidth)
            )
            .zenControlSurfaceShadow()
            .contentShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .onTapGesture {
                if state != .disabled {
                    if let externalFocus {
                        externalFocus.wrappedValue = true
                    } else {
                        isFocused = true
                    }
                }
            }
            .animation(.easeOut(duration: 0.2), value: text)
            .animation(ZenMotionPolicy.animation(.zenQuick, reduceMotion: reduceMotion), value: hasFocus)
            .animation(ZenMotionPolicy.animation(.zenQuick, reduceMotion: reduceMotion), value: state)
            .opacity(state == .disabled ? 0.6 : 1)
            .zenShake(trigger: shakeCount)

            if let message {
                Text(message)
                    .font(.zenGroup)
                    .foregroundStyle(state == .invalid ? Color.zenCritical : Color.zenTextMuted)
                    .transition(.opacity.combined(with: .offset(y: -4)))
            }
        }
        .animation(ZenMotionPolicy.animation(.zenQuick, reduceMotion: reduceMotion), value: message != nil)
        .onChange(of: state) { _, newState in
            if newState == .invalid {
                shakeCount += 1
                ZenHapticEngine.perform(.validationError, haptics: hapticsOverride)
            }
        }
    }

    @ViewBuilder
    private var field: some View {
        switch kind {
        case .plain:
            plainField
        case .secure:
            SecureField(text: $text, prompt: promptText) { Text(prompt) }
                .submitLabel(submitLabel)
                .zenAccessibilityIdentifierIfPresent(accessibilityIdentifier)
        }
    }

    // Explicitly styled prompt: a bare LocalizedStringKey placeholder goes
    // through markdown data detection, so email/URL-shaped prompts (e.g.
    // "name@email.com") render as tinted links instead of placeholder gray.
    private var promptText: Text {
        Text(prompt).foregroundStyle(Color.zenTextMuted)
    }

    @ViewBuilder
    private var plainField: some View {
        switch axis {
        case .horizontal:
            configured(TextField(text: $text, prompt: promptText) { Text(prompt) })
        case .vertical(let lineLimit):
            configured(
                TextField(text: $text, prompt: promptText, axis: .vertical) { Text(prompt) }
                    .lineLimit(lineLimit)
            )
        }
    }

    private func configured<Field: View>(_ field: Field) -> some View {
        field
            .submitLabel(submitLabel)
            .zenKeyboardType(keyboardType)
            .zenAccessibilityIdentifierIfPresent(accessibilityIdentifier)
    }

    private var hasFocus: Bool { externalFocus?.wrappedValue ?? isFocused }

    private func minControlHeight(theme: ZenTheme) -> CGFloat {
        theme.resolvedMetrics.controlHeight
    }

    private func maxControlHeight(theme: ZenTheme) -> CGFloat? {
        switch axis {
        case .horizontal:
            return theme.resolvedMetrics.controlHeight
        case .vertical:
            return nil
        }
    }

    private func borderColor(controlStyle: ZenControlSurfaceStyle) -> Color {
        let colors = ZenTheme.current.resolvedColors

        if state == .invalid {
            return colors.criticalBorder.color
        }

        if state == .disabled {
            return .zenBorder
        }

        if hasFocus || state == .focused {
            return colors.focusRing.color
        }

        switch state {
        case .normal:
            return controlStyle.borderColor
        case .focused:
            return colors.focusRing.color
        case .invalid:
            return colors.criticalBorder.color
        case .disabled:
            return controlStyle.borderColor
        }
    }
}

/// One `.focused` per field: two bindings on one `TextField` fight over it.
private struct ZenTextInputFocus: ViewModifier {
    let external: FocusState<Bool>.Binding?
    let `internal`: FocusState<Bool>.Binding

    func body(content: Content) -> some View {
        if let external {
            content.focused(external)
        } else {
            content.focused(`internal`)
        }
    }
}

private extension View {
    @ViewBuilder
    func zenKeyboardType(_ keyboardType: ZenTextInputKeyboardType) -> some View {
        #if os(iOS)
            switch keyboardType {
            case .default:
                self.keyboardType(.default)
            case .decimalPad:
                self.keyboardType(.decimalPad)
            case .numberPad:
                self.keyboardType(.numberPad)
            case .url:
                self.keyboardType(.URL)
            case .emailAddress:
                self.keyboardType(.emailAddress)
            }
        #else
            self
        #endif
    }

    @ViewBuilder
    func zenAccessibilityIdentifierIfPresent(_ identifier: String?) -> some View {
        if let identifier {
            accessibilityIdentifier(identifier)
        } else {
            self
        }
    }
}

#Preview {
    struct TextInputPreview: View {
        @State private var multilineText = ""

        var body: some View {
            VStack(spacing: ZenSpacing.medium) {
                ZenTextInput(text: .constant("alex@example.com"), prompt: "Email", leadingIcon: .hugeIcon(.envelope))
                ZenTextInput(text: .constant(""), prompt: "name@email.com", leadingIcon: .hugeIcon(.envelope), keyboardType: .emailAddress)
                ZenTextInput(text: .constant(""), prompt: "Password", leadingIcon: .hugeIcon(.lock), kind: .secure, state: .focused)
                ZenTextInput(text: .constant(""), prompt: "Email", leadingIcon: .hugeIcon(.envelope), state: .invalid, message: "Enter a valid email.")
                ZenTextInput(text: $multilineText, prompt: "Type a message...", axis: .vertical(1...6))
            }
            .padding()
            .background(Color.zenBackground)
        }
    }

    return TextInputPreview()
}
