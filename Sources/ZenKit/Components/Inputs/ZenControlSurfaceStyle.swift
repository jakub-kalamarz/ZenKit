import SwiftUI

struct ZenControlSurfaceStyle {
    let backgroundToken: ZenDynamicColor
    let borderToken: ZenDynamicColor
    let borderWidth: CGFloat

    var backgroundColor: Color { backgroundToken.color }
    var borderColor: Color { borderToken.color }

    static func outline(theme: ZenTheme = .current) -> ZenControlSurfaceStyle {
        let colors = theme.resolvedColors

        return ZenControlSurfaceStyle(
            backgroundToken: colors.surface,
            borderToken: colors.borderSubtle,
            borderWidth: 1
        )
    }

    static func field(theme: ZenTheme = .current) -> ZenControlSurfaceStyle {
        let colors = theme.resolvedColors

        return ZenControlSurfaceStyle(
            backgroundToken: colors.surface,
            borderToken: colors.borderSubtle,
            borderWidth: 1
        )
    }

    static func searchField(theme: ZenTheme = .current) -> ZenControlSurfaceStyle {
        let colors = theme.resolvedColors

        return ZenControlSurfaceStyle(
            backgroundToken: colors.surfaceMuted,
            borderToken: colors.borderSubtle,
            borderWidth: 1
        )
    }
}

extension View {
    /// Subtle elevation shared by filled control surfaces (text fields, buttons,
    /// and selection controls) so they read as consistently raised. Apply after
    /// the surface's `clipShape`.
    func zenControlSurfaceShadow() -> some View {
        shadow(
            color: ZenShadow.xs.color,
            radius: ZenShadow.xs.radius,
            x: ZenShadow.xs.x,
            y: ZenShadow.xs.y
        )
    }
}

/// Applies `zenControlSurfaceShadow()` only when enabled, keeping a stable view
/// type so it can sit in a `ButtonStyle` body without breaking animations.
struct ZenConditionalControlShadow: ViewModifier {
    let isEnabled: Bool

    func body(content: Content) -> some View {
        content.shadow(
            color: isEnabled ? ZenShadow.xs.color : .clear,
            radius: ZenShadow.xs.radius,
            x: ZenShadow.xs.x,
            y: ZenShadow.xs.y
        )
    }
}

private struct ZenFieldControlStateKey: EnvironmentKey {
    static let defaultValue: ZenControlState? = nil
}

extension EnvironmentValues {
    var zenFieldControlState: ZenControlState? {
        get { self[ZenFieldControlStateKey.self] }
        set { self[ZenFieldControlStateKey.self] = newValue }
    }
}

struct ZenInputChrome: ViewModifier {
    @Environment(\.zenContainerCornerRadius) private var parentCornerRadius
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    let controlStyle: ZenControlSurfaceStyle
    let state: ZenControlState
    let isFocused: Bool
    let isInsideField: Bool
    let onTap: () -> Void

    func body(content: Content) -> some View {
        let theme = ZenTheme.current
        let cornerRadius = theme.resolvedCornerRadius(for: .nestedControl, parentRadius: parentCornerRadius)

        content
            .frame(maxWidth: .infinity, minHeight: theme.resolvedMetrics.controlHeight, alignment: .leading)
            .background(controlStyle.backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(borderColor(theme: theme), lineWidth: borderWidth)
            )
            .zenControlSurfaceShadow()
            .contentShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .onTapGesture {
                if state != .disabled {
                    onTap()
                }
            }
            .animation(ZenMotionPolicy.animation(.zenQuick, reduceMotion: reduceMotion), value: isFocused)
            .animation(ZenMotionPolicy.animation(.zenQuick, reduceMotion: reduceMotion), value: state)
            .opacity(state == .disabled && !isInsideField ? 0.6 : 1)
    }

    private var borderWidth: CGFloat {
        switch state {
        case .invalid, .focused:
            return 1.5
        case .disabled:
            return controlStyle.borderWidth
        case .normal:
            return isFocused ? 1.5 : controlStyle.borderWidth
        }
    }

    private func borderColor(theme: ZenTheme) -> Color {
        let colors = theme.resolvedColors

        switch state {
        case .invalid:
            return colors.criticalBorder.color
        case .disabled:
            return .zenBorder
        case .focused:
            return colors.focusRing.color
        case .normal:
            return isFocused ? colors.focusRing.color : controlStyle.borderColor
        }
    }
}

extension View {
    func zenInputChrome(
        style: ZenControlSurfaceStyle,
        state: ZenControlState,
        isFocused: Bool,
        isInsideField: Bool = false,
        onTap: @escaping () -> Void
    ) -> some View {
        modifier(
            ZenInputChrome(
                controlStyle: style,
                state: state,
                isFocused: isFocused,
                isInsideField: isInsideField,
                onTap: onTap
            )
        )
    }
}
