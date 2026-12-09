# ``ZenKit/ZenRatingRow``

A labelled, tappable star rating bound to an integer.

@Video(source: "demo-rating", poster: "demo-rating-poster", alt: "ZenRating and ZenRatingRow")

## Overview

Tapping a star updates the binding with a selection haptic through ``ZenTheme`` and a snappy animation that respects Reduce Motion. `maximum` sets the scale (the default is five stars).

### Example

```swift
@State private var quality = 3

ZenRatingRow("Quality", value: $quality)
ZenRatingRow("Priority", value: $quality, maximum: 3)
```
