# ``ZenKit/ZenPopover``

A trigger view that opens a floating panel with arbitrary content.

@Video(source: "demo-popover", poster: "demo-popover-poster", alt: "ZenPopover opening from a text and an icon trigger")

## Overview

Use ``ZenPopover`` for richer or interactive content anchored to a control. For a short text hint use ``ZenTooltip``. Tapping the trigger toggles the popover and plays a button-press haptic via `ZenTheme.haptics`.

### Example

```swift
ZenPopover {
    ZenIcon(icon: .infoCircle)
        .foregroundStyle(Color.zenPrimary)
} content: {
    Text("Helpful information goes here.")
        .font(.zenBody2)
}
```
