# ``ZenKit/ZenInlineStepper``

A compact minus/plus stepper with a custom value label.

@Video(source: "demo-rangeInputs", poster: "demo-rangeInputs-poster", alt: "Week strip, range picker, clip selector and steppers")

## Overview

Use it inside rows and cards where ``ZenStepper`` is too large. The `format` closure renders the current value. Taps fire a haptic.

### Example

```swift
@State private var servings = 4

ZenInlineStepper(value: $servings, in: 1...20) { "\($0) serves" }
```
