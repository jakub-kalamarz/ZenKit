# ``ZenKit/ZenNavigationRow``

A settings-style row with a title, subtitle, leading icon and trailing accessory.

@Video(source: "demo-navigationRow", poster: "demo-navigationRow-poster", alt: "ZenNavigationRow with bare icons and icon badges")

## Overview

Use ``ZenNavigationRow`` as the visual row inside lists. To make it navigate use ``ZenNavigationLink``; to make it run an action use ``ZenNavigationButtonRow``. `iconStyle` is `.bare` or `.badge` (colored background via `iconColor`), and `accessory` is a `ZenNavigationAccessory` such as `.chevron` or `.none`. Add a `trailing` view for values or controls.

### Example

```swift
ZenNavigationRow(
    title: "Notifications",
    subtitle: "Alerts and mentions",
    leadingIcon: .hugeIcon(.bellFill),
    iconColor: .red,
    iconStyle: .badge
)
```
