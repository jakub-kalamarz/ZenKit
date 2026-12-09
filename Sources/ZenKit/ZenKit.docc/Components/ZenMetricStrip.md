# ``ZenKit/ZenMetricStrip``

A grid or row of key metrics, each with a label, value, icon and optional trend.

@Video(source: "demo-metrics", poster: "demo-metrics-poster", alt: "ZenMetricStrip and ZenStatRow")

## Overview

Pass an array of ``ZenMetricValue``. `style` switches between the default and `.compact` look, and `layout` between a `.grid(columns:)` and a `.row`. Add `comparisonValue`, `trend` and `comparisonLogic` (for example `.lessIsBetter`) to colour the change as good or bad. Value changes animate unless Reduce Motion is on. For a single headline figure with a chart use ``ZenStatTile``.

### Example

```swift
ZenMetricStrip(values: [
    ZenMetricValue(label: "Revenue", value: "$12.4K", tint: .zenAccent,
                   iconSource: .hugeIcon(.dollarsignCircle),
                   comparisonValue: "+12%", trend: .up),
    ZenMetricValue(label: "Latency", value: "42ms", tint: .zenWarning,
                   iconSource: .hugeIcon(.bolt),
                   comparisonValue: "-12ms", trend: .down,
                   comparisonLogic: .lessIsBetter),
])
```
