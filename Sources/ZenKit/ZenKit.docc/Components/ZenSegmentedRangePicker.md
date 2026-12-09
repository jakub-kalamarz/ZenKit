# ``ZenKit/ZenSegmentedRangePicker``

A segmented picker for preset ranges such as 24h, 7d, 28d.

@Video(source: "demo-rangeInputs", poster: "demo-rangeInputs-poster", alt: "Week strip, range picker, clip selector and steppers")

## Overview

Use it to switch between preset time ranges on charts and reports. For arbitrary choices use ``ZenSegmentedControl``.

### Example

```swift
@State private var range = "7d"

ZenSegmentedRangePicker(selection: $range, options: ["24h", "7d", "28d", "90d"])
```
