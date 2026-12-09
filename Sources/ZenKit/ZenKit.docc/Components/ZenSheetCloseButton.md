# ``ZenKit/ZenSheetCloseButton``

The close control for a ``ZenSheetContainer`` leading toolbar slot.

@Video(source: "demo-sheet", poster: "demo-sheet-poster", alt: "ZenSheetContainer presentation")

## Overview

Use `ZenSheetCloseButton` so every sheet dismisses with the same glyph, weight and hit area. It carries a localized "Close" accessibility label and uses the standard ``ZenButton`` press feedback.

### Example

```swift
ZenSheetContainer(
    title: "Details",
    toolbarLeading: { ZenSheetCloseButton { isPresented = false } },
    toolbarTrailing: { EmptyView() }
) {
    Text("Sheet content")
}
```
