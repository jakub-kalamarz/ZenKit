# ``ZenKit/ZenIconBadge``

A rounded, tinted tile that holds an icon or a short text label.

@Video(source: "demo-subscription", poster: "demo-subscription-poster", alt: "Subscription card and rows")

## Overview

`ZenIconBadge` is the leading icon tile used by rows and headers. Create it from a HugeIcon, an SF Symbol name, an asset or a text `label`. The tile style (fill, radius) follows ``ZenTheme``.

### Example

```swift
HStack(spacing: ZenSpacing.small) {
    ZenIconBadge(icon: .bellFill, color: .red)
    ZenIconBadge(systemName: "star.fill", color: .yellow)
    ZenIconBadge(label: "ZK", color: .purple)
}
```
