# ``ZenKit/ZenCallout``

A tinted inline note with an optional icon and a message.

@Video(source: "demo-callout", poster: "demo-callout-poster", alt: "ZenCallout, progress bar and loading indicators")

## Overview

Use ``ZenCallout`` for neutral or lightly urgent hints in a page. For a status with a title and actions use ``ZenAlert``. The `tone` is a `ZenCalloutTone`: `.info`, `.success`, `.warning` or `.critical`. This screen also demos ``ZenSegmentedProgressBar``, ``ZenThinkingIndicator``, ``ZenLoadingStateView`` and ``ZenLoading``.

### Example

```swift
ZenCallout(
    icon: "exclamationmark.triangle",
    message: "You're approaching your weekly limit.",
    tone: .warning
)
```
