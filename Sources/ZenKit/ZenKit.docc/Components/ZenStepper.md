# ``ZenKit/ZenStepper``

A labeled stepper for integer or decimal values within a range.

@Video(source: "demo-stepper", poster: "demo-stepper-poster", alt: "ZenStepper incrementing a value")

## Overview

Use it for quantities and small numeric settings. It works with `Int` and `Double`, takes a `step`, and supports a subtitle. For a compact stepper inside a row, see ``ZenInlineStepper``.

### Example

```swift
@State private var pages = 10

ZenStepper("Pages", subtitle: "Max 100", value: $pages, in: 1...100, step: 5)
```
