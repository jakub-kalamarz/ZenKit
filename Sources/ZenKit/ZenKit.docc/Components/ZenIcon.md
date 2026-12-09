# ``ZenKit/ZenIcon``

A single icon view that renders a HugeIcon, an SF Symbol or an asset at a given size.

## Overview

Use `ZenIcon` instead of `Image` so icons share sizing, weight and the symbol-change transition, which is skipped when Reduce Motion is on. Initialisers take a HugeIcon (`icon:`), an SF Symbol name (`systemName:`), an asset, or a ``ZenIconSource``. Components that accept an icon take a `ZenIconSource`.

### Example

```swift
ZenIcon(icon: .plus)
ZenIcon(systemName: "arrow.right", size: 12, weight: .medium)
```
