# ``ZenKit/ZenSparkline``

A minimal line chart without axes.

@Video(source: "demo-charts", poster: "demo-charts-poster", alt: "Charts")

## Overview

Draws a line through `points` (at least two are needed). Size it with a frame; it is the chart inside ``ZenStatTile``.

### Example

```swift
ZenSparkline(points: [4, 9, 6, 12, 10, 18])
    .frame(height: 36)
```
