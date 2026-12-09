# ``ZenKit/ZenProgressBar``

A horizontal determinate progress bar.

@Video(source: "demo-progressBar", poster: "demo-progressBar-poster", alt: "ZenProgressBar values")

## Overview

Pass `progress` from 0 to 1. Changes animate with the snappy motion preset, which is skipped under Reduce Motion. Use ``ZenMeter`` when you also want a label and value, and ``ZenSegmentedProgressBar`` for stepwise progress.

### Example

```swift
VStack(alignment: .leading) {
    Text("Syncing workspace")
    ZenProgressBar(progress: 0.68)
}
```
