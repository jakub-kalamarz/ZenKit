# ``ZenKit/ZenMenu``

A dropdown menu made of a trigger and a list of items.

@Video(source: "demo-menu", poster: "demo-menu-poster", alt: "ZenMenu opening and an item being picked")

## Overview

Use ``ZenMenu`` for contextual actions behind a button or avatar. Compose it from ``ZenMenuTrigger``, ``ZenMenuContent``, ``ZenMenuItem`` and ``ZenMenuSeparator``. A `.destructive` item uses a distinct haptic (limit reached) while normal items give a selection haptic via `ZenTheme.haptics`.

### Example

```swift
ZenMenu {
    ZenMenuTrigger {
        ZenButton("Open menu", variant: .outline) {}
            .allowsHitTesting(false)
    }
} content: {
    ZenMenuContent {
        ZenMenuItem("Edit") {}
        ZenMenuItem("Duplicate") {}
        ZenMenuSeparator()
        ZenMenuItem("Delete", variant: .destructive) {}
    }
}
```
