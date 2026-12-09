# ``ZenKit/ZenEmptyContent``

The slot of ``ZenEmpty`` for actions such as a retry or create button.

@Video(source: "demo-emptyState", poster: "demo-emptyState-poster", alt: "ZenEmpty with an icon, title, description and action")

## Overview

Use ``ZenEmptyContent`` only inside ``ZenEmpty``, usually within ``ZenEmptyHeader``. See ``ZenEmpty`` for a full assembly.

### Example

```swift
ZenEmptyContent {
    ZenButton("Retry") {}
}
```
