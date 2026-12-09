# ``ZenKit/ZenCombobox``

A searchable multi-select dropdown.

@Video(source: "demo-combobox", poster: "demo-combobox-poster", alt: "ZenCombobox selecting several searchable options")

## Overview

Use it to pick many items from a long list with a search field. The selection is a `Set<String>`. For short lists use ``ZenMultiSelect``.

### Example

```swift
@State private var languages: Set<String> = []

ZenCombobox(
    selection: $languages,
    options: ["Swift", "Kotlin", "Rust", "Go"],
    placeholder: "Select languages...",
    label: "Languages"
)
```
