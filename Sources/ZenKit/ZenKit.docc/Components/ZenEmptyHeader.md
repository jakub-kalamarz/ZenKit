# ``ZenKit/ZenEmptyHeader``

The grouping part of ``ZenEmpty`` that stacks the media, title and description.

@Video(source: "demo-emptyState", poster: "demo-emptyState-poster", alt: "ZenEmpty with an icon, title, description and action")

## Overview

Place ``ZenEmptyMedia``, ``ZenEmptyTitle`` and ``ZenEmptyDescription`` inside it; put actions in ``ZenEmptyContent`` next to it, inside ``ZenEmpty``.

### Example

```swift
ZenEmptyHeader {
    ZenEmptyTitle { Text("Nothing here yet") }
    ZenEmptyDescription { Text("Items you add will appear here.") }
}
```
