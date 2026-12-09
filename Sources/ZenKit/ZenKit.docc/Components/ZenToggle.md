# ``ZenKit/ZenToggle``

A labeled on/off switch row with an optional subtitle.

@Video(source: "demo-toggle", poster: "demo-toggle-poster", alt: "ZenToggle being switched on and off")

## Overview

Use it for binary settings. Add a `subtitle` to explain the effect. Switching plays a haptic via `ZenTheme.haptics`.

### Example

```swift
@State private var autoSave = true

ZenToggle(
    "Auto-save",
    isOn: $autoSave,
    subtitle: "Saves changes every 30 seconds"
)
```
