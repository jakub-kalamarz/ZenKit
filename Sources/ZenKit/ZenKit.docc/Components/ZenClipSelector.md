# ``ZenKit/ZenClipSelector``

A two-handle selector for a lower and upper bound over labeled stops.

@Video(source: "demo-rangeInputs", poster: "demo-rangeInputs-poster", alt: "Week strip, range picker, clip selector and steppers")

## Overview

Use it to select a span such as a time window from labeled stops. Dragging triggers haptics and animates unless Reduce Motion is on.

### Example

```swift
@State private var lower = 1
@State private var upper = 4

ZenClipSelector(lower: $lower, upper: $upper, labels: ["30d", "7d", "24h", "6h", "1h", "now"])
```
