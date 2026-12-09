# ``ZenKit/ZenEmptyMedia``

The icon or illustration slot of ``ZenEmpty``.

@Video(source: "demo-emptyState", poster: "demo-emptyState-poster", alt: "ZenEmpty with an icon, title, description and action")

## Overview

Use ``ZenEmptyMedia`` only inside ``ZenEmpty``, usually within ``ZenEmptyHeader``. See ``ZenEmpty`` for a full assembly.

### Example

```swift
ZenEmptyMedia(variant: .icon) {
    ZenIcon(icon: .magnifyingglass, size: 24)
}
```
