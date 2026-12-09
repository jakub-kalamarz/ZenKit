# ``ZenKit/ZenTagInput``

A field for entering and removing free-form tags.

@Video(source: "demo-tagInput", poster: "demo-tagInput-poster", alt: "ZenTagInput adding and removing tags")

## Overview

Use it for labels, skills and keywords. Entered tags are shown as removable chips bound to an array of strings. For choosing from a fixed list use ``ZenMultiSelect`` or ``ZenCombobox``.

### Example

```swift
@State private var tags = ["swift", "swiftui"]

ZenTagInput(tags: $tags, prompt: "Add skill…")
```
