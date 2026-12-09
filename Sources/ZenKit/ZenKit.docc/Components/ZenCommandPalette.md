# ``ZenKit/ZenCommandPalette``

A searchable, keyboard-friendly command list presented as an overlay.

@Video(source: "demo-commandPalette", poster: "demo-commandPalette-poster", alt: "ZenCommandPalette filtering and running a command")

## Overview

Use ``ZenCommandPalette`` for Cmd+K style launchers. Give it ``ZenCommandItem`` values, optionally grouped and with shortcut hints, and bind `isPresented`. Highlight moves and selection play haptics, and the entrance animation respects Reduce Motion.

### Example

```swift
.overlay {
    if isPresented {
        ZenCommandPalette(
            isPresented: $isPresented,
            items: [
                .init(label: "New File", icon: "doc.badge.plus", group: "File", shortcut: "⌘N", action: {}),
                .init(label: "Find", icon: "magnifyingglass", group: "Edit", shortcut: "⌘F", action: {})
            ]
        )
    }
}
```
