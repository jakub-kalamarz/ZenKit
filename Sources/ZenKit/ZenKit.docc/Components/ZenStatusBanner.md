# ``ZenKit/ZenStatusBanner``

A compact one-line banner that reports a critical, warning or success status.

@Video(source: "demo-statusBanner", poster: "demo-statusBanner-poster", alt: "ZenStatusBanner in critical, warning and success tones")

## Overview

Use ``ZenStatusBanner`` for short inline status text such as form errors. For a banner with a title, an action or a dismiss button use ``ZenAlert``. The `tone` is a `ZenBannerTone`: `.critical`, `.warning` or `.success`. Changing the tone animates the colors and respects Reduce Motion.

### Example

```swift
VStack(spacing: ZenSpacing.small) {
    ZenStatusBanner(tone: .critical, message: "Invalid email or password.")
    ZenStatusBanner(tone: .success, message: "Google account linked successfully.")
}
```
