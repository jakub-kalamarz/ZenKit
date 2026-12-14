import SwiftUI

public struct ZenInputGroup<Leading: View, Trailing: View>: View {
    @Binding private var text: String
    private let placeholder: LocalizedStringKey
    private let label: LocalizedStringKey?
    private let leading: Leading?
    private let trailing: Trailing?

    public init(
        text: Binding<String>,
        placeholder: LocalizedStringKey = "",
        label: LocalizedStringKey? = nil,
        @ViewBuilder leading: () -> Leading,
        @ViewBuilder trailing: () -> Trailing
    ) {
        self._text = text
        self.placeholder = placeholder
        self.label = label
        self.leading = leading()
        self.trailing = trailing()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: ZenSpacing.xSmall) {
            if let label {
                ZenFieldLabel(label)
            }

            ZenTextInput(text: $text, prompt: placeholder) {
                if let leading {
                    leading
                }
            } trailing: {
                if let trailing {
                    trailing
                }
            }
        }
    }
}

extension ZenInputGroup where Leading == EmptyView {
    public init(
        text: Binding<String>,
        placeholder: LocalizedStringKey = "",
        label: LocalizedStringKey? = nil,
        @ViewBuilder trailing: () -> Trailing
    ) {
        self._text = text
        self.placeholder = placeholder
        self.label = label
        self.leading = nil
        self.trailing = trailing()
    }
}

extension ZenInputGroup where Trailing == EmptyView {
    public init(
        text: Binding<String>,
        placeholder: LocalizedStringKey = "",
        label: LocalizedStringKey? = nil,
        @ViewBuilder leading: () -> Leading
    ) {
        self._text = text
        self.placeholder = placeholder
        self.label = label
        self.leading = leading()
        self.trailing = nil
    }
}

#Preview("ZenInputGroup") {
    struct InputGroupPreview: View {
        @State private var url = ""
        @State private var amount = ""

        var body: some View {
            VStack(spacing: ZenSpacing.medium) {
                ZenInputGroup(text: $url, placeholder: "example.com", label: "URL") {
                    Text("https://")
                } trailing: {
                    EmptyView()
                }

                ZenInputGroup(text: $amount, placeholder: "0.00", label: "Amount") {
                    Text("$")
                } trailing: {
                    Text("USD")
                }
            }
            .padding()
            .background(Color.zenBackground)
        }
    }

    return InputGroupPreview()
}
