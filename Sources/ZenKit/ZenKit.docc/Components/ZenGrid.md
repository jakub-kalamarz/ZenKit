# ``ZenKit/ZenGrid``

A grid of identifiable items with fixed or adaptive columns.

@Video(source: "demo-grid", poster: "demo-grid-poster", alt: "ZenGrid layouts")

## Overview

`ZenGrid` wraps `LazyVGrid` with the library spacing. Use `.fixed(n)` for a set number of columns, or `.adaptive(minimum:)` (the default is 160pt) to let the column count follow the available width. Items are laid out lazily from any random-access collection.

### Example

```swift
ZenGrid(items, columns: .adaptive(minimum: 120)) { item in
    VStack {
        RoundedRectangle(cornerRadius: 8, style: .continuous)
            .fill(item.color.opacity(0.2))
            .frame(height: 60)
        Text(item.title)
    }
}
```
