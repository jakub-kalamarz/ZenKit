import SwiftUI

public enum ZenTextInputKind: Equatable, Sendable {
    case plain
    case secure
}

public enum ZenTextInputAxis: Equatable, Sendable {
    case horizontal
    case vertical(ClosedRange<Int>)
}

public enum ZenTextInputKeyboardType: Equatable, Sendable {
    case `default`
    case decimalPad
    case numberPad
    case url
    case emailAddress
}

public enum ZenTextInputClearMode: Equatable, Sendable {
    case never
    case whileEditing
    case always
}

public enum ZenControlState: Equatable, Sendable {
    case normal
    case focused
    case invalid
    case disabled
}

public struct ZenTextInput<Leading: View, Trailing: View>: View {
    @Environment(\.zenFieldControlState) private var fieldControlState
    @Environment(\.zenHapticsOverride) private var hapticsOverride
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Binding private var text: String
    @FocusState private var isFocused: Bool
    @State private var isSecureRevealed = false
    @State private var shakeCount = 0

    private let prompt: LocalizedStringKey
    private let leadingIcon: ZenIconSource?
    private let trailingIcon: ZenIconSource?
    private let leadingContent: Leading?
    private let trailingContent: Trailing?
    private let kind: ZenTextInputKind
    private let allowsSecureReveal: Bool
    private let clearButtonMode: ZenTextInputClearMode
    private let axis: ZenTextInputAxis
    private let explicitState: ZenControlState?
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
        kind: ZenTextInputKind = .plain,
        allowsSecureReveal: Bool = true,
        clearButtonMode: ZenTextInputClearMode = .never,
        axis: ZenTextInputAxis = .horizontal,
        state: ZenControlState? = nil,
        message: LocalizedStringKey? = nil,
        submitLabel: SubmitLabel = .done,
        keyboardType: ZenTextInputKeyboardType = .default,
        accessibilityIdentifier: String? = nil,
        isFocused: FocusState<Bool>.Binding? = nil,
        @ViewBuilder leading: () -> Leading,
        @ViewBuilder trailing: () -> Trailing
    ) {
        _text = text
        self.externalFocus = isFocused
        self.prompt = prompt
        self.leadingIcon = nil
        self.trailingIcon = nil
        self.leadingContent = leading()
        self.trailingContent = trailing()
        self.kind = kind
        self.allowsSecureReveal = allowsSecureReveal
        self.clearButtonMode = clearButtonMode
        self.axis = axis
        self.explicitState = state
        self.message = message
        self.submitLabel = submitLabel
        self.keyboardType = keyboardType
        self.accessibilityIdentifier = accessibilityIdentifier
    }

    public var body: some View {
        let theme = ZenTheme.current
        let controlStyle = ZenControlSurfaceStyle.field(theme: theme)
        let resolvedState = explicitState ?? fieldControlState ?? .normal
        let showsClear = shouldShowClearButton(state: resolvedState)

        VStack(alignment: .leading, spacing: ZenSpacing.xSmall) {
            HStack(alignment: isMultiline ? .top : .center, spacing: ZenSpacing.small) {
                if let leadingIcon {
                    ZenIcon(source: leadingIcon, size: 15)
                        .font(.zenBody)
                        .foregroundStyle(iconColor(state: resolvedState))
                        .frame(width: 16, height: 16)
                        .padding(.top, isMultiline ? 2 : 0)
                } else if let leadingContent {
                    leadingContent
                        .font(.zenBody2)
                        .foregroundStyle(Color.zenTextMuted)
                        .padding(.top, isMultiline ? 2 : 0)
                }

                field
                    .font(.zenIntro)
                    .foregroundStyle(Color.zenTextPrimary)
                    .textFieldStyle(.plain)
                    .disabled(resolvedState == .disabled)
                    .modifier(ZenTextInputFocus(external: externalFocus, internal: $isFocused))

                if showsClear {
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

                if kind == .secure && allowsSecureReveal && resolvedState != .disabled {
                    Button {
                        isSecureRevealed.toggle()
                    } label: {
                        ZenIcon(icon: isSecureRevealed ? .eyeSlash : .eye, size: 15)
                            .foregroundStyle(Color.zenTextMuted)
                            .frame(width: 24, height: 24)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(isSecureRevealed ? "Hide password" : "Show password")
                }

                if let trailingIcon {
                    ZenIcon(source: trailingIcon, size: 15)
                        .font(.zenBody)
                        .foregroundStyle(iconColor(state: resolvedState))
                        .padding(.top, isMultiline ? 2 : 0)
                } else if let trailingContent {
                    trailingContent
                        .font(.zenBody2)
                        .foregroundStyle(Color.zenTextMuted)
                        .padding(.top, isMultiline ? 2 : 0)
                }
            }
            .animation(ZenMotionPolicy.animation(.zenQuick, reduceMotion: reduceMotion), value: showsClear)
            .padding(.vertical, theme.resolvedMetrics.fieldVerticalPadding)
            .padding(.horizontal, 12)
            .zenInputChrome(
                style: controlStyle,
                state: resolvedState,
                isFocused: hasFocus,
                isInsideField: fieldControlState != nil && explicitState == nil
            ) {
                focusField()
            }
            .zenShake(trigger: shakeCount)

            if let message {
                Text(message)
                    .font(.zenGroup)
                    .foregroundStyle(resolvedState == .invalid ? Color.zenCritical : Color.zenTextMuted)
                    .transition(.opacity.combined(with: .offset(y: -4)))
            }
        }
        .animation(ZenMotionPolicy.animation(.zenQuick, reduceMotion: reduceMotion), value: message != nil)
        .onChange(of: resolvedState) { _, newState in
            if newState == .invalid {
                shakeCount += 1
                ZenHapticEngine.perform(.validationError, haptics: hapticsOverride)
            }
        }
    }

    private func focusField() {
        if let externalFocus {
            externalFocus.wrappedValue = true
        } else {
            isFocused = true
        }
    }

    private var isMultiline: Bool {
        if case .vertical = axis {
            return true
        }
        return false
    }

    private func shouldShowClearButton(state: ZenControlState) -> Bool {
        guard state != .disabled, !text.isEmpty else { return false }
        switch clearButtonMode {
        case .never:
            return false
        case .whileEditing:
            return hasFocus
        case .always:
            return true
        }
    }

    private func iconColor(state: ZenControlState) -> Color {
        if state == .invalid {
            return .zenCritical
        }
        if hasFocus || state == .focused {
            return .zenTextPrimary
        }
        return .zenTextMuted
    }

    @ViewBuilder
    private var field: some View {
        switch kind {
        case .plain:
            plainField
        case .secure:
            if isSecureRevealed {
                TextField(text: $text, prompt: promptText) { Text(prompt) }
                    .submitLabel(submitLabel)
                    .zenSecureInputBehavior()
                    .zenAccessibilityIdentifierIfPresent(accessibilityIdentifier)
            } else {
                SecureField(text: $text, prompt: promptText) { Text(prompt) }
                    .submitLabel(submitLabel)
                    .zenSecureInputBehavior()
                    .zenAccessibilityIdentifierIfPresent(accessibilityIdentifier)
            }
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
}

extension ZenTextInput where Leading == EmptyView, Trailing == EmptyView {
    public init(
        text: Binding<String>,
        prompt: LocalizedStringKey,
        leadingIcon: ZenIconSource? = nil,
        trailingIcon: ZenIconSource? = nil,
        leadingIconAsset: String? = nil,
        trailingIconAsset: String? = nil,
        kind: ZenTextInputKind = .plain,
        allowsSecureReveal: Bool = true,
        clearButtonMode: ZenTextInputClearMode = .never,
        axis: ZenTextInputAxis = .horizontal,
        state: ZenControlState? = nil,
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
        self.leadingContent = nil
        self.trailingContent = nil
        self.kind = kind
        self.allowsSecureReveal = allowsSecureReveal
        self.clearButtonMode = clearButtonMode
        self.axis = axis
        self.explicitState = state
        self.message = message
        self.submitLabel = submitLabel
        self.keyboardType = keyboardType
        self.accessibilityIdentifier = accessibilityIdentifier
    }
}

extension ZenTextInput where Leading == EmptyView {
    public init(
        text: Binding<String>,
        prompt: LocalizedStringKey,
        kind: ZenTextInputKind = .plain,
        allowsSecureReveal: Bool = true,
        clearButtonMode: ZenTextInputClearMode = .never,
        axis: ZenTextInputAxis = .horizontal,
        state: ZenControlState? = nil,
        message: LocalizedStringKey? = nil,
        submitLabel: SubmitLabel = .done,
        keyboardType: ZenTextInputKeyboardType = .default,
        accessibilityIdentifier: String? = nil,
        isFocused: FocusState<Bool>.Binding? = nil,
        @ViewBuilder trailing: () -> Trailing
    ) {
        _text = text
        self.externalFocus = isFocused
        self.prompt = prompt
        self.leadingIcon = nil
        self.trailingIcon = nil
        self.leadingContent = nil
        self.trailingContent = trailing()
        self.kind = kind
        self.allowsSecureReveal = allowsSecureReveal
        self.clearButtonMode = clearButtonMode
        self.axis = axis
        self.explicitState = state
        self.message = message
        self.submitLabel = submitLabel
        self.keyboardType = keyboardType
        self.accessibilityIdentifier = accessibilityIdentifier
    }
}

extension ZenTextInput where Trailing == EmptyView {
    public init(
        text: Binding<String>,
        prompt: LocalizedStringKey,
        kind: ZenTextInputKind = .plain,
        allowsSecureReveal: Bool = true,
        clearButtonMode: ZenTextInputClearMode = .never,
        axis: ZenTextInputAxis = .horizontal,
        state: ZenControlState? = nil,
        message: LocalizedStringKey? = nil,
        submitLabel: SubmitLabel = .done,
        keyboardType: ZenTextInputKeyboardType = .default,
        accessibilityIdentifier: String? = nil,
        isFocused: FocusState<Bool>.Binding? = nil,
        @ViewBuilder leading: () -> Leading
    ) {
        _text = text
        self.externalFocus = isFocused
        self.prompt = prompt
        self.leadingIcon = nil
        self.trailingIcon = nil
        self.leadingContent = leading()
        self.trailingContent = nil
        self.kind = kind
        self.allowsSecureReveal = allowsSecureReveal
        self.clearButtonMode = clearButtonMode
        self.axis = axis
        self.explicitState = state
        self.message = message
        self.submitLabel = submitLabel
        self.keyboardType = keyboardType
        self.accessibilityIdentifier = accessibilityIdentifier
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
                self
                    .keyboardType(.URL)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)
                    .textContentType(.URL)
            case .emailAddress:
                self
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)
                    .textContentType(.emailAddress)
            }
        #else
            self
        #endif
    }

    @ViewBuilder
    func zenSecureInputBehavior() -> some View {
        #if os(iOS)
            self
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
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
        @State private var email = "alex@example.com"
        @State private var password = "secret-password"
        @State private var amount = ""
        @State private var multilineText = ""

        var body: some View {
            VStack(spacing: ZenSpacing.medium) {
                ZenTextInput(
                    text: $email,
                    prompt: "Email",
                    leadingIcon: .hugeIcon(.envelope),
                    clearButtonMode: .always,
                    keyboardType: .emailAddress
                )
                ZenTextInput(
                    text: $password,
                    prompt: "Password",
                    leadingIcon: .hugeIcon(.lock),
                    kind: .secure,
                    state: .focused
                )
                ZenTextInput(text: $amount, prompt: "0.00", keyboardType: .decimalPad) {
                    Text("$")
                } trailing: {
                    Text("USD")
                }
                ZenTextInput(
                    text: .constant(""),
                    prompt: "Email",
                    leadingIcon: .hugeIcon(.envelope),
                    state: .invalid,
                    message: "Enter a valid email."
                )
                ZenTextInput(
                    text: $multilineText,
                    prompt: "Type a message...",
                    leadingIcon: .hugeIcon(.envelope),
                    axis: .vertical(2...6)
                )
            }
            .padding()
            .background(Color.zenBackground)
        }
    }

    return TextInputPreview()
}
