# ``ZenKit/ZenAutocomplete``

A text field that suggests matching items as you type.

@Video(source: "demo-autocomplete", poster: "demo-autocomplete-poster", alt: "ZenAutocomplete suggesting matches while typing")

## Overview

Use it when the value is free text but suggestions help, such as countries or names. For choosing multiple items from a list use ``ZenCombobox``.

### Example

```swift
@State private var country = ""

ZenAutocomplete(
    text: $country,
    placeholder: "Search countries...",
    label: "Country",
    items: ["Poland", "Portugal", "Peru"]
)
```
