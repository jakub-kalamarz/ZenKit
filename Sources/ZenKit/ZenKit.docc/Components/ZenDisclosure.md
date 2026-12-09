# ``ZenKit/ZenDisclosure``

A collapsible section with a title, optional subtitle and leading icon.

@Video(source: "demo-disclosure", poster: "demo-disclosure-poster", alt: "ZenDisclosure expanding")

## Overview

Use `ZenDisclosure` to hide secondary content such as advanced options or FAQs. Start it open with `isExpanded: true`. Toggling plays a toggle haptic through ``ZenTheme`` and animates the expansion, which respects Reduce Motion.

### Example

```swift
ZenDisclosure(
    "Advanced Settings",
    subtitle: "Power user options",
    leadingIcon: .hugeIcon(.gearshape2)
) {
    Text("API access: Enabled")
}
```
