# ``ZenKit/ZenSidebar``

A collapsible sidebar with grouped items, badges and nested children.

@Video(source: "demo-sidebar", poster: "demo-sidebar-poster", alt: "ZenSidebar collapsing and expanding")

## Overview

Use ``ZenSidebar`` for app-level navigation on wide layouts. Pass flat `items` or ``ZenSidebarGroup`` values, bind `selectedId`, and bind `isCollapsed` to let ``ZenSidebarToggle`` collapse it. Expanding children and collapsing animate, and selection plays a haptic.

### Example

```swift
@State private var selectedId: String? = "dashboard"
@State private var isCollapsed = false

ZenSidebar(
    items: [
        .init(id: "dashboard", label: "Dashboard", icon: "square.grid.2x2"),
        .init(id: "team", label: "Team", icon: "person.2", badge: "3")
    ],
    selectedId: $selectedId,
    isCollapsed: $isCollapsed
)
```
