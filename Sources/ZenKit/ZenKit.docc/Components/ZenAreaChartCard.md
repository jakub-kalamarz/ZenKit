# ``ZenKit/ZenAreaChartCard``

A card with a title, total and an area chart over time.

@Video(source: "demo-charts", poster: "demo-charts-poster", alt: "Charts")

## Overview

Pass ``ZenChartPoint`` values (date and value). The chart animates when the data changes, unless Reduce Motion is on. For comparing two series use ``ZenTrendChartCard``; for stacked segments use ``ZenBarChart``.

### Example

```swift
ZenAreaChartCard(
    title: "Total Requests",
    total: "10.84k",
    points: (0..<8).map { i in
        ZenChartPoint(date: Date().addingTimeInterval(Double(i) * 86_400), value: Double(120 + i * 9))
    }
)
```
