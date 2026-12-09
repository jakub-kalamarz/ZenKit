# ``ZenKit/ZenSettingGroup``

A vertical stack with standard spacing for settings and navigation rows.

@Video(source: "demo-settings", poster: "demo-settings-poster", alt: "Settings screen")

## Overview

`ZenSettingGroup` spaces its rows consistently, for example several ``ZenNavigationRow`` values inside one ``ZenCard``. For a full settings screen, combine ``ZenScreen`` with ``ZenSection`` groups instead. The group has no surface of its own; put it inside exactly one surface.

### Example

```swift
ZenCard {
    ZenSettingGroup {
        ZenNavigationRow(title: "Notifications", subtitle: "Manage alerts")
        ZenNavigationRow(title: "Language") { Text("English") }
    }
}
```
