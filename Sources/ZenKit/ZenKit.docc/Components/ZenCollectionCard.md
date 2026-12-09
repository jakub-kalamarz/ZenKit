# ``ZenKit/ZenCollectionCard``

A titled group of items with an optional subtitle and badge.

@Video(source: "demo-card", poster: "demo-card-poster", alt: "ZenCard variants")

## Overview

Use `ZenCollectionCard` for a named list of items, such as recent projects, with a short count or status in the optional `badgeText`. It is meant to sit inside a ``ZenCard`` or directly on the screen background; don't put a surface inside it.

### Example

```swift
ZenCollectionCard(title: "Recent Projects", subtitle: "3 items", badgeText: "New") {
    VStack(spacing: ZenSpacing.xSmall) {
        Text("Zenshi iOS")
        Text("Design System")
        Text("API Gateway")
    }
}
```
