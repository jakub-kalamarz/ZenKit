# ``ZenKit/ZenSkeleton``

A shimmering rounded placeholder shown while content loads.

@Video(source: "demo-skeleton", poster: "demo-skeleton-poster", alt: "ZenSkeleton placeholders forming a list")

## Overview

Compose several ``ZenSkeleton`` views to mirror the layout that is loading. Omit `width` to fill the available width, and raise `cornerRadius` for pills or avatars. For a single waiting indicator use ``ZenSpinner`` instead.

### Example

```swift
HStack(spacing: ZenSpacing.small) {
    ZenSkeleton(width: 38, height: 38, cornerRadius: 10)
    VStack(alignment: .leading, spacing: 6) {
        ZenSkeleton(width: 140, height: 13)
        ZenSkeleton(width: 100, height: 11)
    }
}
```
