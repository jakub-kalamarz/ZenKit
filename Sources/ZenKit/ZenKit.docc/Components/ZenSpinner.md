# ``ZenKit/ZenSpinner``

An indeterminate loading indicator with a morphing ring.

@Video(source: "demo-spinner", poster: "demo-spinner-poster", alt: "ZenSpinner in small, medium and large sizes")

## Overview

Use ``ZenSpinner`` for short, inline waits. For a full loading state with a title and message use ``ZenLoading``; for placeholder content use ``ZenSkeleton``. Choose a `ZenSpinnerSize` (`.small`, `.medium`, `.large`, `.custom(diameter:)`), a `tint`, and whether the track ring is shown. With Reduce Motion enabled the spinner stops animating.

### Example

```swift
HStack(spacing: ZenSpacing.large) {
    ZenSpinner(size: .small)
    ZenSpinner(tint: .zenSuccess)
    ZenSpinner(size: .large, showsTrack: false)
}
```
