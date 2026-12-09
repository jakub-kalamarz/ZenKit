# ``ZenKit/ZenTable``

A table of identifiable rows with custom column content and optional selection.

@Video(source: "demo-table", poster: "demo-table-poster", alt: "ZenTable")

## Overview

Define columns with ``ZenTableColumn`` (an id, a title, an optional fixed width and a cell builder) and pass identifiable `rows`. With `selectable: true` and a `selection` set, rows get checkboxes. For a statistics table with fixed metrics columns use ``ZenMetricsTable``.

### Example

```swift
ZenTable(
    rows: users,
    columns: [
        ZenTableColumn(id: "name", title: "Name") { user in Text(user.name) },
        ZenTableColumn(id: "role", title: "Role", width: .fixed(100)) { user in
            ZenBadge(LocalizedStringKey(user.role))
        },
    ],
    selectable: true,
    selection: $selection
)
```
