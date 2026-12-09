import SwiftUI

/// A compact stat tile: a title (with optional menu), a headline value and a
/// signed delta, and a sparkline. Sized for a dashboard grid.
public struct ZenStatTile: View {
    private let title: String
    private let value: String
    private let deltaPercent: Double?
    private let points: [Double]
    private let onMenu: (() -> Void)?
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// - Parameters:
    ///   - title: Metric name.
    ///   - value: Formatted headline value (e.g. "998", "2.43 MB").
    ///   - deltaPercent: Signed percent change vs the previous period (nil hides it).
    ///   - points: Sparkline values in time order.
    ///   - onMenu: Optional handler for the "…" menu button.
    public init(
        title: String,
        value: String,
        deltaPercent: Double? = nil,
        points: [Double],
        onMenu: (() -> Void)? = nil
    ) {
        self.title = title
        self.value = value
        self.deltaPercent = deltaPercent
        self.points = points
        self.onMenu = onMenu
    }

    public var body: some View {
        ZenCard {
            VStack(alignment: .leading, spacing: ZenSpacing.small) {
                HStack {
                    Text(title)
                        .font(.zen(.body2, weight: .medium))
                        .foregroundStyle(Color.zenTextMuted)
                        .lineLimit(1)
                    Spacer(minLength: ZenSpacing.xSmall)
                    if let onMenu {
                        Button(action: onMenu) {
                            ZenIcon(icon: .ellipsis)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(Color.zenTextMuted)
                        }
                        .buttonStyle(.plain)
                    }
                }

                HStack(alignment: .firstTextBaseline, spacing: ZenSpacing.xSmall) {
                    Text(value)
                        .font(.zen(.stat, weight: .bold))
                        .foregroundStyle(Color.zenTextPrimary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                        .contentTransition(.numericText())
                        .animation(ZenMotionPolicy.animation(.zenSnappy, reduceMotion: reduceMotion), value: value)
                    if let deltaPercent { ZenDelta(percent: deltaPercent) }
                }

                ZenSparkline(points: points)
                    .frame(height: 36)
            }
        }
    }
}

#Preview("ZenStatTile") {
    let points = [3.0, 5, 4, 8, 6, 20, 7, 5, 9, 30, 8, 6]
    return LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
        ZenStatTile(title: "Total Requests", value: "998", deltaPercent: 43.0, points: points)
        ZenStatTile(title: "Cache Hit Rate", value: "3.11%", deltaPercent: -74.5, points: points)
    }
    .padding()
    .background(Color.zenBackground)
}
