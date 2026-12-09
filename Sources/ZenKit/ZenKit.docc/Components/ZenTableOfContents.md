# ``ZenKit/ZenTableOfContents``

A list of section links with nesting levels and an active indicator.

@Video(source: "demo-tableOfContents", poster: "demo-tableOfContents-poster", alt: "ZenTableOfContents highlighting the active section")

## Overview

Use ``ZenTableOfContents`` beside long documents. Each ``ZenTOCItem`` has an `id`, a label and a `level` for indentation; bind `activeId` to track the current section. Selecting plays a haptic and animates the indicator (respecting Reduce Motion).

### Example

```swift
@State private var activeId: String? = "overview"

ZenTableOfContents(
    items: [
        .init(id: "overview", label: "Overview"),
        .init(id: "npm", label: "npm", level: 1)
    ],
    activeId: $activeId
)
```
