# ``ZenKit/ZenDelta``

A signed percentage change tinted as good or bad.

@Video(source: "demo-charts", poster: "demo-charts-poster", alt: "Charts")

## Overview

By default an increase is good (green); pass `increaseIsGood: false` for metrics like latency or churn. `size` can be `.small`. The value animates unless Reduce Motion is on.

### Example

```swift
ZenDelta(percent: 43.0)
ZenDelta(percent: -8.0, increaseIsGood: false)
ZenDelta(percent: 12.3, size: .small)
```
