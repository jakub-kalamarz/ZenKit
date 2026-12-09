# ``ZenKit/ZenCardSection``

A small muted heading that labels a group of cards or content.

@Video(source: "demo-card", poster: "demo-card-poster", alt: "ZenCard variants")

## Overview

Place `ZenCardSection` above a ``ZenCard`` (or several) to name the group, in the bold muted group style. The title is either a localized string or a `Text` for verbatim content. It adds no surface of its own, so it never breaks the one-surface-layer rule.

### Example

```swift
ZenCardSection("Up next") {
    ZenCard {
        Text("Content goes here")
    }
}
```
