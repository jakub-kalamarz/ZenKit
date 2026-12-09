import SwiftUI

public struct ZenDisclosure<Content: View>: View {
    @Environment(\.zenContainerCornerRadius) private var parentCornerRadius
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.zenHapticsOverride) private var hapticsOverride
    @State private var isExpanded: Bool

    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    private let leadingIcon: ZenIconSource?
    private let content: () -> Content

    public init(
        _ title: LocalizedStringKey,
        subtitle: LocalizedStringKey? = nil,
        leadingIcon: ZenIconSource? = nil,
        leadingIconSystemName: String? = nil,
        isExpanded: Bool = false,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.title = title
        self.subtitle = subtitle
        self.leadingIcon = leadingIcon ?? leadingIconSystemName.map(ZenIconSource.system)
        _isExpanded = State(initialValue: isExpanded)
        self.content = content
    }

    public var body: some View {
        #if DEBUG
        #endif
        let theme = ZenTheme.current
        let cornerRadius = theme.resolvedCornerRadius(for: .nestedControl, parentRadius: parentCornerRadius)

        VStack(spacing: 0) {
            Button {
                ZenHapticEngine.perform(.toggleChange, haptics: hapticsOverride)
                withAnimation(ZenMotionPolicy.animation(.zenSnappy, reduceMotion: reduceMotion)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack(spacing: ZenSpacing.small) {
                    if let leadingIcon {
                        ZenIcon(source: leadingIcon, size: 16)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color.zenTextMuted)
                            .frame(width: 20, height: 20)
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text(title)
                            .font(.zen(.body2, weight: .medium))
                            .foregroundStyle(Color.zenTextPrimary)

                        if let subtitle {
                            Text(subtitle)
                                .font(.zenGroup)
                                .foregroundStyle(Color.zenTextMuted)
                        }
                    }

                    Spacer(minLength: ZenSpacing.small)

                    ZenIcon(icon: .chevronRight, size: 12)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(Color.zenTextMuted)
                        .rotationEffect(.degrees(isExpanded ? 90 : 0))
                }
                .padding(.vertical, 12)
                .padding(.horizontal, ZenSpacing.medium)
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            if isExpanded {
                Rectangle()
                    .fill(Color.zenBorder)
                    .frame(height: 1)

                content()
                    .environment(\.zenContainerCornerRadius, cornerRadius)
                    .padding(ZenSpacing.medium)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .background(Color.zenSurface)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .strokeBorder(Color.zenBorder, lineWidth: 1)
        )
    }
}

#Preview {
    VStack(spacing: ZenSpacing.small) {
        ZenDisclosure("Advanced Settings", leadingIcon: .hugeIcon(.gearshape)) {
            VStack(alignment: .leading, spacing: ZenSpacing.xSmall) {
                Text("Configure advanced options below.")
                    .font(.zenGroup)
                    .foregroundStyle(Color.zenTextMuted)
            }
        }

        ZenDisclosure("Notifications", subtitle: "Email and push", leadingIcon: .hugeIcon(.bell), isExpanded: true) {
            VStack(spacing: ZenSpacing.xSmall) {
                Text("Push notifications are enabled.")
                    .font(.zenGroup)
                    .foregroundStyle(Color.zenTextMuted)
                Text("Email digest: weekly")
                    .font(.zenGroup)
                    .foregroundStyle(Color.zenTextMuted)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
    .padding()
    .background(Color.zenBackground)
}
