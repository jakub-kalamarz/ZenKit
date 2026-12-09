# ``ZenKit/ZenTrendChartCard``

A card that charts clicks and impressions over time with an optional comparison period.

@Video(source: "demo-charts", poster: "demo-charts-poster", alt: "Charts")

## Overview

Pass ``ZenTrendPoint`` values; the `compareClicks` and `compareImpressions` fields draw the previous period. Data changes animate unless Reduce Motion is on.

### Example

```swift
ZenTrendChartCard(
    title: "Trend",
    points: [
        ZenTrendPoint(date: Date(), clicks: 24, impressions: 168, compareClicks: 19, compareImpressions: 144),
    ]
)
```
