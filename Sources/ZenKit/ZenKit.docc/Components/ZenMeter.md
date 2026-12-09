# ``ZenKit/ZenMeter``

A labelled meter showing how much of a limit is used.

@Video(source: "demo-meter", poster: "demo-meter-poster", alt: "ZenMeter")

## Overview

Pass `value` from 0 to 100 and a `label`. By default the value is shown as a percentage; use `customValue` for text like "750 / 1,000" and `showValue: false` to hide it. `tint` overrides the indicator colour. Changes animate unless Reduce Motion is on. For a bare bar use ``ZenProgressBar``.

### Example

```swift
ZenMeter(value: 75, label: "API requests", customValue: "750 / 1,000")
ZenMeter(value: 60, label: "Warning level", tint: .zenWarning)
```
