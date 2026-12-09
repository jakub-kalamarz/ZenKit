# ``ZenKit/ZenSectionHeader``

The title and optional subtitle above a ``ZenSection``.

@Video(source: "demo-section", poster: "demo-section-poster", alt: "ZenSection with rows")

## Overview

Pass title and subtitle as view builders so you can use localized `Text` or styled content. The subtitle is optional; use the title-only initializer when you do not need one.

### Example

```swift
ZenSectionHeader {
    Text("Workspace")
} subtitle: {
    Text("Shared settings and access")
}
```
