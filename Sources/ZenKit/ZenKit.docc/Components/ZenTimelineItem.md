# ``ZenKit/ZenTimelineItem``

One event in a ``ZenTimeline``: an indicator column, a header and content.

@Video(source: "demo-timeline", poster: "demo-timeline-poster", alt: "ZenTimeline")

## Overview

`ZenTimelineItem` lays out the indicator and the connecting ``ZenTimelineSeparator`` next to the header and content. Pass `showsSeparator: false` for the last item, or supply your own `separator` view. Content may include a ``ZenCard`` since the timeline itself draws no surface.

### Example

```swift
ZenTimelineItem(showsSeparator: false) {
    ZenTimelineIndicator { Text("3") }
} header: {
    ZenTimelineHeader {
        ZenTimelineTitle("Verification")
        ZenTimelineDate("Queued")
    }
} content: {
    ZenTimelineContent { Text("Run package tests before release.") }
}
```
