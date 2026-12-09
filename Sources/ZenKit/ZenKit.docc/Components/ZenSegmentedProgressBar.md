# ``ZenKit/ZenSegmentedProgressBar``

A progress bar split into equal steps, such as for onboarding.

@Video(source: "demo-callout", poster: "demo-callout-poster", alt: "ZenSegmentedProgressBar advancing step by step")

## Overview

Use ``ZenSegmentedProgressBar`` for step-based flows. For continuous values use ``ZenProgressBar``. `current` is clamped to `0...total`.

### Example

```swift
ZenSegmentedProgressBar(current: step, total: 5)
```
