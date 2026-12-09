# ``ZenKit/ZenSegmentedControl``

A segmented control for choosing one of a few options.

@Video(source: "demo-segmentedControl", poster: "demo-segmentedControl-poster", alt: "ZenSegmentedControl switching segments")

## Overview

Use it for two to five mutually exclusive choices that should all stay visible; for longer lists use ``ZenPickerRow`` or ``ZenRadioGroup``. Segments can be strings or `RawRepresentable` enum cases, and individual segments can be disabled. The selection animates (respecting Reduce Motion) and fires a haptic.

### Example

```swift
@State private var view = "List"

ZenSegmentedControl(
    title: "View",
    selection: $view,
    segments: ["List", "Grid", "Board"]
)
```
