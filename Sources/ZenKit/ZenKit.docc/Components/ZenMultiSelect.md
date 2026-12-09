# ``ZenKit/ZenMultiSelect``

A menu-based control for selecting several options.

@Video(source: "demo-multiSelect", poster: "demo-multiSelect-poster", alt: "ZenMultiSelect choosing several options")

## Overview

Use it for filters and visible-column pickers. In the default immediate mode each tap updates the binding; with `mode: .deferred` changes are applied only after the user confirms. Provide `summaryLabel` to customize the trigger text. For free-form search, see ``ZenCombobox``.

### Example

```swift
enum Filter: String, CaseIterable { case open, closed, mine }
@State private var filters: Set<Filter> = []

ZenMultiSelect(
    title: "Filters",
    selection: $filters,
    options: Filter.allCases,
    mode: .deferred
) { option in
    Text(option.rawValue)
}
```
