# ``ZenKit/ZenStatTile``

A tile with a title, headline value, delta and sparkline.

@Video(source: "demo-charts", poster: "demo-charts-poster", alt: "Charts")

## Overview

Use `ZenStatTile` in a two-column grid for dashboard KPIs. `deltaPercent` renders a ``ZenDelta`` and `points` draws a ``ZenSparkline``. Provide `onMenu` to show a menu button. Data changes animate unless Reduce Motion is on.

### Example

```swift
ZenStatTile(title: "Total Requests", value: "998", deltaPercent: 43.0, points: [4, 9, 6, 12, 10, 18])
```
