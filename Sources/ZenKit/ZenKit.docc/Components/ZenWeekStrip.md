# ``ZenKit/ZenWeekStrip``

A horizontal strip of days for picking a date.

@Video(source: "demo-rangeInputs", poster: "demo-rangeInputs-poster", alt: "Week strip, range picker, clip selector and steppers")

## Overview

Use it for quick date selection within a bounded range, for example a schedule header. Selection animates unless Reduce Motion is on.

### Example

```swift
@State private var date = Date()
let range = Date.now...Date.now.addingTimeInterval(86400 * 30)

ZenWeekStrip(selection: $date, in: range)
```
