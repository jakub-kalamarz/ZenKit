# ``ZenKit/ZenTimeline``

A vertical list of events connected by a line, built from structural primitives.

@Video(source: "demo-timeline", poster: "demo-timeline-poster", alt: "ZenTimeline")

## Overview

`ZenTimeline` only stacks its children; each event is a ``ZenTimelineItem`` made of a ``ZenTimelineIndicator``, a ``ZenTimelineHeader`` (with ``ZenTimelineTitle`` and ``ZenTimelineDate``) and ``ZenTimelineContent``. This lets you build activity feeds or richer pipeline layouts. Set `showsSeparator: false` on the last item.

### Example

```swift
ZenTimeline {
    ZenTimelineItem {
        ZenTimelineIndicator { ZenIcon(systemName: "plus", size: 12) }
    } header: {
        ZenTimelineHeader {
            ZenTimelineTitle("Task created")
            ZenTimelineDate("9:00 AM")
        }
    } content: {
        ZenTimelineContent { Text("Created by Alex Johnson") }
    }
}
```
