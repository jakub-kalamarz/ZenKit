# ``ZenKit/ZenBreadcrumbs``

A path of items separated by chevrons that shows where the user is.

@Video(source: "demo-breadcrumbs", poster: "demo-breadcrumbs-poster", alt: "ZenBreadcrumbs navigating a path")

## Overview

Use ``ZenBreadcrumbs`` for hierarchical navigation. Items with an `action` are tappable (selection haptic via `ZenTheme.haptics`); the last item is usually the current page and has no action.

### Example

```swift
ZenBreadcrumbs(items: [
    .init(label: "Home", icon: "house", action: {}),
    .init(label: "Settings", action: {}),
    .init(label: "Account")
])
```
