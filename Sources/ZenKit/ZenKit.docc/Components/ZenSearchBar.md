# ``ZenKit/ZenSearchBar``

A search field with a clear button.

@Video(source: "demo-searchBar", poster: "demo-searchBar-poster", alt: "ZenSearchBar filtering as the user types")

## Overview

Use it above lists and in toolbars to collect a query. Set `prompt` for contextual placeholder text. For suggestions while typing use ``ZenAutocomplete``.

### Example

```swift
@State private var query = ""

ZenSearchBar(text: $query, prompt: "Search members…")
```
