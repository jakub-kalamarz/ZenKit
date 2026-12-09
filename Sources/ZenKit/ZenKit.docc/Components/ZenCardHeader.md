# ``ZenKit/ZenCardHeader``

An icon-led title and subtitle row for the top of a ``ZenCard``.

@Video(source: "demo-card", poster: "demo-card-poster", alt: "ZenCard variants")

## Overview

Use `ZenCardHeader` as the whole content of a card that acts as a labelled entry (for example a settings category), or at the top of a larger card. When both `leadingIcon` and `iconColor` are set, the icon renders in a ``ZenIconBadge``.

### Example

```swift
ZenCard {
    ZenCardHeader(
        title: "Security",
        subtitle: "Password and two-factor auth",
        leadingIcon: .hugeIcon(.shieldFill),
        iconColor: .green
    )
}
```
