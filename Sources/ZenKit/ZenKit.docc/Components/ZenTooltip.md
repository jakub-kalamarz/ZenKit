# ``ZenKit/ZenTooltip``

Wraps a view so a long press reveals a short text hint.

@Video(source: "demo-tooltip", poster: "demo-tooltip-poster", alt: "ZenTooltip showing a hint on long press")

## Overview

Use ``ZenTooltip`` to label icon-only controls. For longer or interactive content use ``ZenPopover``. Showing the tooltip plays a selection haptic via `ZenTheme.haptics`.

### Example

```swift
ZenTooltip("Share this item") {
    ZenIcon(icon: .squareAndArrowUp)
        .foregroundStyle(Color.zenTextMuted)
}
```
