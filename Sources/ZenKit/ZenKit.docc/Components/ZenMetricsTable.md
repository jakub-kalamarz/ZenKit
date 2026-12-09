# ``ZenKit/ZenMetricsTable``

A card with a segmented period picker and a table of clicks, impressions, CTR and position.

@Video(source: "demo-metricsTable", poster: "demo-metricsTable-poster", alt: "ZenMetricsTable")

## Overview

Compose it from a ``ZenMetricsTableHeader`` and ``ZenMetricsTableRow`` values. `segments` define the period switcher and `selection` binds the active one. For general tables use ``ZenTable``.

### Example

```swift
ZenMetricsTable(
    title: "Top Queries",
    segments: [
        ZenMetricsTableSegment(id: "7d", count: 7, title: "Last 7 days"),
        ZenMetricsTableSegment(id: "28d", count: 28, title: "Last 28 days"),
    ],
    selection: $segment
) {
    ZenMetricsTableHeader()
    ZenMetricsTableRow(title: "query1.com", values: ZenMetricsTableValues(clicks: "1.2K", impressions: "10K", ctr: "12%", position: "3.4"))
}
```
