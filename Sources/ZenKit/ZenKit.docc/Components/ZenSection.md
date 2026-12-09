# ``ZenKit/ZenSection``

A muted grouping container for settings-style rows, with optional header and footer.

@Video(source: "demo-section", poster: "demo-section-poster", alt: "ZenSection with rows")

## Overview

`ZenSection` is a softer container that holds stronger inner surfaces such as rows and pickers. Use it for lists of settings or navigation rows; use ``ZenCard`` for free-form content. Header and footer are optional view builders, typically ``ZenSectionHeader`` and ``ZenSectionFooter``.

The section is itself the surface: don't nest a ``ZenCard`` or another ``ZenSection`` inside it. Its corner radius is derived from the parent container.

### Example

```swift
ZenSection {
    ZenPickerRow(
        title: "Language",
        leadingIcon: .hugeIcon(.globe),
        iconColor: .cyan,
        selection: $language,
        options: ["English", "Polish", "German"]
    ) { Text($0) }
} header: {
    ZenSectionHeader { Text("Preferences") }
} footer: {
    ZenSectionFooter { Text("Used for notifications.") }
}
```
