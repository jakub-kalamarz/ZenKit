# ``ZenKit/ZenBarChart``

A stacked bar chart over time with selectable bars.

@Video(source: "demo-charts", poster: "demo-charts-poster", alt: "Charts")

## Overview

Each ``ZenBarPoint`` holds a date and coloured ``ZenBarSegment`` values. Bind `selection` to a date to track the selected bar.

### Example

```swift
@State private var selection: Date?

ZenBarChart(
    points: [
        ZenBarPoint(date: Date(), segments: [
            ZenBarSegment(id: "Success", value: 42, color: .zenPrimary),
            ZenBarSegment(id: "Errors", value: 3, color: .zenCritical),
        ]),
    ],
    selection: $selection
)
```
