import SwiftUI

public struct ZenPickerRow<Option: Hashable & Sendable, OptionLabel: View>: View {
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    private let leadingIcon: ZenIconSource?
    private let iconColor: Color?
    @Binding private var selection: Option
    private let options: [Option]
    private let optionLabel: (Option) -> OptionLabel
    @Environment(\.zenHapticsOverride) private var hapticsOverride

    public init(
        title: LocalizedStringKey,
        subtitle: LocalizedStringKey? = nil,
        leadingIcon: ZenIconSource? = nil,
        leadingIconSystemName: String? = nil,
        iconColor: Color? = nil,
        selection: Binding<Option>,
        options: [Option],
        @ViewBuilder optionLabel: @escaping (Option) -> OptionLabel
    ) {
        self.title = title
        self.subtitle = subtitle
        self.leadingIcon = leadingIcon ?? leadingIconSystemName.map(ZenIconSource.system)
        self.iconColor = iconColor
        _selection = selection
        self.options = options
        self.optionLabel = optionLabel
    }

    public var body: some View {
        #if DEBUG
        #endif
        Menu {
            ForEach(options, id: \.self) { option in
                Button {
                    guard selection != option else { return }
                    ZenHapticEngine.perform(.selectionChange, haptics: hapticsOverride)
                    selection = option
                } label: {
                    optionLabel(option)
                }
            }
        } label: {
            ZenSettingRow(
                title: title,
                subtitle: subtitle,
                leadingIcon: leadingIcon,
                iconColor: iconColor
            ) {
                HStack(spacing: ZenSpacing.xSmall) {
                    optionLabel(selection)
                        .id(selection)
                        .transition(.opacity)
                    ZenIcon(icon: .chevronUpChevronDown, size: 11)
                }
            }
            .animation(.zenQuick, value: selection)
        }
    }
}

#Preview {
    struct PreviewContainer: View {
        @State private var language = "English"
        let options = ["English", "Polish", "German"]

        var body: some View {
            ZenCard {
                ZenPickerRow(
                    title: "Language",
                    subtitle: "Used for notifications",
                    leadingIcon: .hugeIcon(.globe),
                    selection: $language,
                    options: options
                ) { option in
                    Text(option)
                }
            }
            .padding()
            .background(Color.zenBackground)
        }
    }

    return PreviewContainer()
}
