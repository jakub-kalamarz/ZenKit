# ``ZenKit/ZenMenuSeparator``

A divider between groups of items in a ``ZenMenu``.

@Video(source: "demo-menu", poster: "demo-menu-poster", alt: "ZenMenu opening and an item being picked")

## Overview

Use ``ZenMenuSeparator`` inside ``ZenMenu``; see it for a complete example.

### Example

```swift
ZenMenuContent {
    ZenMenuItem("Edit") {}
    ZenMenuSeparator()
    ZenMenuItem("Delete", variant: .destructive) {}
}
```
