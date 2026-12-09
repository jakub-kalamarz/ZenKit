# ``ZenKit/ZenSwipeRow``

Wraps a row so swiping reveals trailing actions.

@Video(source: "demo-swipeRow", poster: "demo-swipeRow-poster", alt: "ZenSwipeRow revealing Archive and Delete")

## Overview

Use ``ZenSwipeRow`` for list rows with quick actions such as archive or delete, each a ``ZenSwipeAction``. Armed actions animate (respecting Reduce Motion) and a limit-reached haptic plays via `ZenTheme.haptics`.

### Example

```swift
ZenSwipeRow(
    trailingActions: [
        ZenSwipeAction(label: "Archive", systemIconName: "archivebox", tint: .zenWarning) {},
        ZenSwipeAction(label: "Delete", systemIconName: "trash", tint: .zenCritical) {}
    ]
) {
    ZenNavigationRow(title: "Sprint Planning", subtitle: "Weekly team sync", accessory: .none)
}
```
