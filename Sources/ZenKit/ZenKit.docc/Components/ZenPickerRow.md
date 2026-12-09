# ``ZenKit/ZenPickerRow``

A settings-style row with a menu for picking one option.

@Video(source: "demo-pickerRow", poster: "demo-pickerRow-poster", alt: "ZenPickerRow opening its option menu")

## Overview

Use it in forms and settings lists where the choice is secondary content. It takes a title, optional subtitle and leading icon, and a menu of options rendered by a label closure. For always-visible choices use ``ZenSegmentedControl`` or ``ZenRadioGroup``.

### Example

```swift
@State private var language = "English"

ZenPickerRow(
    title: "Language",
    subtitle: "Used for notifications",
    leadingIcon: .hugeIcon(.globe),
    selection: $language,
    options: ["English", "Polish", "German"]
) { option in
    Text(option)
}
```
