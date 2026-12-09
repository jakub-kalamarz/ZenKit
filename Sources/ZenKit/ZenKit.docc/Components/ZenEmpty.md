# ``ZenKit/ZenEmpty``

A container for an empty state, assembled from header, media, title, description and content parts.

@Video(source: "demo-emptyState", poster: "demo-emptyState-poster", alt: "ZenEmpty with an icon, title, description and action")

## Overview

Use ``ZenEmpty`` when a list, search or screen has nothing to show. Build it from ``ZenEmptyHeader`` (holding ``ZenEmptyMedia``, ``ZenEmptyTitle`` and ``ZenEmptyDescription``) and ``ZenEmptyContent`` for actions. Its parts fade in one after another, and appear immediately when Reduce Motion is on.

### Example

```swift
ZenEmpty {
    ZenEmptyHeader {
        ZenEmptyMedia(variant: .icon) {
            ZenIcon(icon: .magnifyingglass, size: 24)
        }
        ZenEmptyTitle { Text("No results found") }
        ZenEmptyDescription { Text("Try adjusting your search or filter.") }
    }
    ZenEmptyContent {
        ZenButton("Clear filters") {}
    }
}
```
