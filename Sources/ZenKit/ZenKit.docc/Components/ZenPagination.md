# ``ZenKit/ZenPagination``

Previous/next paging controls, either with page numbers or a compact label.

@Video(source: "demo-pagination", poster: "demo-pagination-poster", alt: "ZenPagination changing pages")

## Overview

Use ``ZenPagination`` for paged lists or tables. `style` is `.full` (page numbers) or `.simple` (prev/next with label). Changing page plays a selection haptic and animates.

### Example

```swift
@State private var page = 5

ZenPagination(currentPage: $page, totalPages: 20, style: .full)
```
