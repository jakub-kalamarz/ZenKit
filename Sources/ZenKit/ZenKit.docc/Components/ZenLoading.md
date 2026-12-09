# ``ZenKit/ZenLoading``

A centered loading state with a spinner, an optional title and an optional message.

@Video(source: "demo-spinner", poster: "demo-spinner-poster", alt: "ZenLoading below the spinner sizes")

## Overview

Use ``ZenLoading`` when a whole area is waiting for content. It is built on ``ZenSpinner``. For a loading state with default session-restore copy see ``ZenLoadingStateView``.

### Example

```swift
ZenLoading(title: "Preparing your session", message: "Restoring your secure session.")
    .frame(height: 160)
```
