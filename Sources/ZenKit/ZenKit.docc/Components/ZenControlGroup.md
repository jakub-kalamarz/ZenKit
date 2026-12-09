# ``ZenKit/ZenControlGroup``

A labeled group of related controls laid out horizontally or vertically.

@Video(source: "demo-rangeInputs", poster: "demo-rangeInputs-poster", alt: "Week strip, range picker, clip selector and steppers")

## Overview

Use it to arrange buttons or inputs that belong together under one label.

### Example

```swift
ZenControlGroup(layout: .horizontal) {
    ZenButton("Edit") {}
    ZenButton("Duplicate", variant: .secondary) {}
} label: {
    Text("Actions")
}
```
