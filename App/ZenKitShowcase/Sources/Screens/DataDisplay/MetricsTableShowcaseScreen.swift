import SwiftUI
import ZenKit

struct MetricsTableShowcaseScreen: View {
    @State private var segment = "7d"

    var body: some View {
        ShowcaseScreen(title: "Metrics Table") {
            ZenMetricsTable(
                title: "Top Queries",
                segments: [
                    ZenMetricsTableSegment(id: "7d", count: 7, title: "Last 7 days"),
                    ZenMetricsTableSegment(id: "28d", count: 28, title: "Last 28 days"),
                    ZenMetricsTableSegment(id: "90d", count: 90, title: "Last 90 days"),
                ],
                selection: $segment
            ) {
                ZenMetricsTableHeader()
                ZenMetricsTableRow(title: "query1.com", values: ZenMetricsTableValues(clicks: "1.2K", impressions: "10K", ctr: "12%", position: "3.4"))
                ZenMetricsTableRow(title: "query2.com", values: ZenMetricsTableValues(clicks: "800", impressions: "8K", ctr: "10%", position: "5.6"))
                ZenMetricsTableRow(title: "query3.com", values: ZenMetricsTableValues(clicks: "500", impressions: "5K", ctr: "10%", position: "7.8"))
            }
        }
    }
}
