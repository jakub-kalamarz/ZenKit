import SwiftUI
import ZenKit

struct ChartsShowcaseScreen: View {
    @State private var seed = 0
    @State private var barSelection: Date?

    private let now = Date(timeIntervalSince1970: 1_750_000_000)

    private var points: [Double] {
        (0..<12).map { i in Double(4 + ((i + seed) * 7 + seed * 5) % 26) }
    }

    private var areaPoints: [ZenChartPoint] {
        (0..<8).map { i in
            ZenChartPoint(date: now.addingTimeInterval(Double(i) * 86_400), value: Double(120 + ((i + seed) * 37) % 90))
        }
    }

    private var barPoints: [ZenBarPoint] {
        (0..<12).map { i in
            ZenBarPoint(
                date: now.addingTimeInterval(Double(i) * 3600),
                segments: [
                    ZenBarSegment(id: "Success", value: Double(20 + ((i + seed) * 13) % 60), color: .zenPrimary),
                    ZenBarSegment(id: "Errors", value: Double(((i + seed) * 7) % 9), color: .zenCritical),
                ]
            )
        }
    }

    private var trendPoints: [ZenTrendPoint] {
        (0..<6).map { i in
            let clicks = Double(10 + ((i + seed) * 11) % 30)
            return ZenTrendPoint(
                date: now.addingTimeInterval(Double(i) * 86_400),
                clicks: clicks,
                impressions: clicks * 7,
                compareClicks: clicks * 0.8,
                compareImpressions: clicks * 6
            )
        }
    }

    var body: some View {
        ShowcaseScreen(title: "Charts") {
            ZenButton("Shuffle data", fullWidth: true) {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) { seed += 1 }
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: ZenSpacing.medium) {
                ZenStatTile(title: "Total Requests", value: "\(998 + seed * 137)", deltaPercent: 43.0 - Double(seed) * 9, points: points)
                ZenStatTile(title: "Cache Hit Rate", value: String(format: "%.2f%%", 3.11 + Double(seed) * 1.7), deltaPercent: -74.5 + Double(seed) * 12, points: points.reversed())
            }

            ShowcaseGroup(title: "Delta", subtitle: "Signed change with good/bad tint") {
                HStack(spacing: ZenSpacing.large) {
                    ZenDelta(percent: 43.0 - Double(seed) * 9)
                    ZenDelta(percent: -8.0 + Double(seed) * 3, increaseIsGood: false)
                    ZenDelta(percent: 12.3, size: .small)
                }
            }

            ShowcaseGroup(title: "Sparkline") {
                ZenSparkline(points: points)
                    .frame(height: 36)
            }

            ZenAreaChartCard(title: "Total Requests", total: "10.84k", points: areaPoints)

            ShowcaseGroup(title: "Bar Chart") {
                ZenBarChart(points: barPoints, selection: $barSelection)
            }

            ZenTrendChartCard(title: "Trend", points: trendPoints)
        }
    }
}
