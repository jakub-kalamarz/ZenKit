# ``ZenKit/ZenLoadingStateView``

A loading state with a default "Preparing your session" title and a custom message.

@Video(source: "demo-callout", poster: "demo-callout-poster", alt: "ZenLoadingStateView with a message")

## Overview

Use ``ZenLoadingStateView`` for session or startup waits; use ``ZenLoading`` when you want full control over the title.

### Example

```swift
ZenLoadingStateView(message: "Restoring your secure session.")
    .frame(height: 120)
```
