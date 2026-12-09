# ``ZenKit/ZenMenubar``

A horizontal bar of icon buttons with an optional selected item.

@Video(source: "demo-menubar", poster: "demo-menubar-poster", alt: "ZenMenubar selection moving between items")

## Overview

Use ``ZenMenubar`` for editor toolbars or compact tab-like switches. Each ``ZenMenubarItem`` has an icon, an optional label and an action; `selectedId` highlights one. Taps play a selection haptic.

### Example

```swift
ZenMenubar(
    items: [
        .init(id: "bold", icon: "bold", action: { selected = "bold" }),
        .init(id: "italic", icon: "italic", action: { selected = "italic" })
    ],
    selectedId: selected
)
```
