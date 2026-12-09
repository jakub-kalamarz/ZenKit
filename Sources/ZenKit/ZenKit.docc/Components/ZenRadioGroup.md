# ``ZenKit/ZenRadioGroup``

A group of radio options in default or card appearance.

@Video(source: "demo-radioGroup", poster: "demo-radioGroup-poster", alt: "ZenRadioGroup selecting an option")

## Overview

Use it for a single choice among a few visible options. Options are `ZenRadioOption` values with a label and optional description. Selecting plays a selection haptic and animates unless Reduce Motion is on. For standalone cards see ``ZenSelectCard``.

### Example

```swift
@State private var plan = "pro"

ZenRadioGroup(
    selection: $plan,
    appearance: .card,
    options: [
        .init(value: "free", label: "Free", description: "Up to 3 projects"),
        .init(value: "pro", label: "Pro", description: "Unlimited projects"),
    ]
)
```
