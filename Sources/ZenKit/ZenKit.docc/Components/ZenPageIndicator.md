# ``ZenKit/ZenPageIndicator``

A draggable capsule page indicator for pagers and onboarding.

@Video(source: "demo-pageIndicator", poster: "demo-pageIndicator-poster", alt: "ZenPageIndicator")

## Overview

Bind `currentPage` for an interactive indicator that you can tap or drag to scrub between pages, or pass a constant for a static one. It plays selection haptics as the page changes and animates with a spring. Set the tints for a branded palette.

### Example

```swift
@State private var page = 0

ZenPageIndicator(pageCount: 4, currentPage: $page)
```
