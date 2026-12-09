# ``ZenKit/ZenTimelineHeader``

The title row of a ``ZenTimelineItem``.

@Video(source: "demo-timeline", poster: "demo-timeline-poster", alt: "ZenTimeline")

## Overview

Place a ``ZenTimelineTitle`` and a ``ZenTimelineDate`` inside; they sit on one baseline-aligned row.

### Example

```swift
ZenTimelineHeader {
    ZenTimelineTitle("Comment added")
    ZenTimelineDate("1:42 PM")
}
```
