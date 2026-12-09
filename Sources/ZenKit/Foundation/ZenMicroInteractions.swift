import SwiftUI

/// Shared micro-interaction helpers so components animate the same way and honor Reduce Motion.
extension Animation {
    /// Default spring for selection indicators, chips and state swaps.
    static let zenSnappy = Animation.spring(response: 0.32, dampingFraction: 0.82)
    /// Default ease for press, focus and appear feedback.
    static let zenQuick = Animation.easeOut(duration: 0.16)
}

enum ZenMotionPolicy {
    static func isReduced(_ reduceMotion: Bool) -> Bool {
        reduceMotion || ZenTheme.current.motion == .reduced
    }

    /// Returns `nil` (no animation) when motion is reduced.
    static func animation(_ animation: Animation, reduceMotion: Bool) -> Animation? {
        isReduced(reduceMotion) ? nil : animation
    }
}

/// Press feedback for tappable rows and cards: a light highlight and a subtle scale-down.
struct ZenPressableStyle: ButtonStyle {
    var scale: CGFloat = 0.98
    var highlight: Bool = true

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        let reduced = ZenMotionPolicy.isReduced(reduceMotion)
        configuration.label
            .contentShape(Rectangle())
            .background {
                if highlight {
                    Color.zenSurfaceMuted
                        .opacity(configuration.isPressed ? 1 : 0)
                }
            }
            .scaleEffect(configuration.isPressed && !reduced ? scale : 1)
            .animation(.zenQuick, value: configuration.isPressed)
    }
}

/// Horizontal shake used to signal a validation error.
private struct ZenShakeModifier<Trigger: Equatable>: ViewModifier {
    let trigger: Trigger
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func body(content: Content) -> some View {
        if ZenMotionPolicy.isReduced(reduceMotion) {
            content
        } else {
            content.keyframeAnimator(initialValue: CGFloat(0), trigger: trigger) { view, offset in
                view.offset(x: offset)
            } keyframes: { _ in
                KeyframeTrack {
                    SpringKeyframe(-7, duration: 0.06)
                    SpringKeyframe(6, duration: 0.08)
                    SpringKeyframe(-4, duration: 0.08)
                    SpringKeyframe(2, duration: 0.08)
                    SpringKeyframe(0, duration: 0.1)
                }
            }
        }
    }
}

extension View {
    /// Shakes the view horizontally each time `trigger` changes.
    func zenShake<Trigger: Equatable>(trigger: Trigger) -> some View {
        modifier(ZenShakeModifier(trigger: trigger))
    }

    /// Scale + fade entrance for overlays (menus, popovers, tooltips, alerts).
    func zenPopTransition(anchor: UnitPoint = .center) -> some View {
        transition(.scale(scale: 0.94, anchor: anchor).combined(with: .opacity))
    }
}
