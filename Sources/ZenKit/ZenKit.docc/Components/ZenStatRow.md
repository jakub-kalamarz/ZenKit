# ``ZenKit/ZenStatRow``

A list row with a title, subtitle and a few trailing metrics.

@Video(source: "demo-metrics", poster: "demo-metrics-poster", alt: "ZenMetricStrip and ZenStatRow")

## Overview

Use `ZenStatRow` for ranked or comparative lists, such as projects with downloads and ratings. Separate rows with a `Divider`. For tabular data with sortable columns use ``ZenTable``.

### Example

```swift
ZenStatRow(
    title: "Zenshi iOS",
    subtitle: "Mobile app",
    metrics: [
        ZenMetricValue(label: "Stars", value: "4.9"),
        ZenMetricValue(label: "DL", value: "12K", tint: .zenSuccess),
    ]
)
```
