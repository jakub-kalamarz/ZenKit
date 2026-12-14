import SwiftUI

public struct ZenSensitiveInput: View {
    @Binding private var text: String
    private let placeholder: LocalizedStringKey
    private let label: LocalizedStringKey?

    public init(
        text: Binding<String>,
        placeholder: LocalizedStringKey = "",
        label: LocalizedStringKey? = nil
    ) {
        self._text = text
        self.placeholder = placeholder
        self.label = label
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: ZenSpacing.xSmall) {
            if let label {
                ZenFieldLabel(label)
            }

            ZenTextInput(
                text: $text,
                prompt: placeholder,
                kind: .secure,
                allowsSecureReveal: true
            )
        }
    }
}

#Preview("ZenSensitiveInput") {
    struct SensitiveInputPreview: View {
        @State private var password = ""
        @State private var apiKey = "sk-1234567890abcdef"

        var body: some View {
            VStack(spacing: ZenSpacing.medium) {
                ZenSensitiveInput(text: $password, placeholder: "Enter password", label: "Password")
                ZenSensitiveInput(text: $apiKey, placeholder: "API Key", label: "API Key")
            }
            .padding()
            .background(Color.zenBackground)
        }
    }

    return SensitiveInputPreview()
}
