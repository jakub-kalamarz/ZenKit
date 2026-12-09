import SwiftUI

public enum ZenBannerTone {
    case critical
    case warning
    case success
}

public struct ZenStatusBanner: View {
    @Environment(\.zenContainerCornerRadius) private var parentCornerRadius
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let tone: ZenBannerTone
    private let message: Text

    public init(tone: ZenBannerTone = .critical, message: LocalizedStringKey) {
        self.tone = tone
        self.message = Text(message)
    }

    public init(tone: ZenBannerTone = .critical, message: String) {
        self.tone = tone
        self.message = Text(LocalizedStringKey(message))
    }

    /// A message that is already in the reader's language — an error the app localized itself, or
    /// text from a server. Shown as given: wrapping it in a `LocalizedStringKey` would look it up in
    /// the catalog a second time, which only ever matches by accident.
    public init(tone: ZenBannerTone = .critical, verbatim message: String) {
        self.tone = tone
        self.message = Text(verbatim: message)
    }

    public var body: some View {
        #if DEBUG
        #endif
        let theme = ZenTheme.current
        let cornerRadius = theme.resolvedCornerRadius(for: .nestedControl, parentRadius: parentCornerRadius)

        HStack(alignment: .center, spacing: ZenSpacing.small) {
            ZenIcon(icon: icon, size: 15)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(tintColor)
                .padding(.top, 1)

            message
                .font(.zenGroup)
                .foregroundStyle(tintColor)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 12)
        .background(backgroundColor)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .strokeBorder(borderColor, lineWidth: 1)
        )
        .transition(.move(edge: .top).combined(with: .opacity))
        .animation(ZenMotionPolicy.animation(.zenSnappy, reduceMotion: reduceMotion), value: tone)
    }

    private var icon: HugeIcon {
        switch tone {
        case .critical:
            return .exclamationmarkTriangleFill
        case .warning:
            return .infoCircleFill
        case .success:
            return .checkmarkCircleFill
        }
    }

    private var tintColor: Color {
        switch tone {
        case .critical:
            return .zenCritical
        case .warning:
            return .zenWarning
        case .success:
            return .zenSuccess
        }
    }

    private var backgroundColor: Color {
        switch tone {
        case .critical:
            return .zenCriticalTint
        case .warning:
            return .zenWarningTint
        case .success:
            return .zenSuccessTint
        }
    }

    private var borderColor: Color {
        let colors = ZenTheme.current.resolvedColors

        switch tone {
        case .critical:
            return colors.criticalBorder.color
        case .warning:
            return colors.warningBorder.color
        case .success:
            return colors.successBorder.color
        }
    }
}

#Preview {
    VStack(spacing: ZenSpacing.medium) {
        ZenStatusBanner(message: "Invalid email or password.")
        ZenStatusBanner(tone: .warning, message: "Connection looks unstable.")
        ZenStatusBanner(tone: .success, message: "Google account linked.")
    }
    .padding()
}
