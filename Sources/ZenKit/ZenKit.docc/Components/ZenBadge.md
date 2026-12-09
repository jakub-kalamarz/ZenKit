# ``ZenKit/ZenBadge``

A compact label with semantic tone, optional icon, selection and remove actions.

@Video(source: "demo-badge", poster: "demo-badge-poster", alt: "ZenBadge variants")

## Overview

Use `ZenBadge` for statuses and tags. Tones are neutral, success, warning and critical; `tint` overrides the colour. Provide `action` plus `isSelected` for a toggleable chip, and `onRemove` for a removable one. Selection changes animate and respect Reduce Motion. For a table of tags with an input, see ``ZenTagInput``.

### Example

```swift
HStack {
    ZenBadge("Synced", tone: .success)
    ZenBadge("Swift", isSelected: true) { }
    ZenBadge("Design", tone: .warning, onRemove: {})
    ZenBadge("Featured", iconSource: .hugeIcon(.starFill), tint: .yellow)
}
```
