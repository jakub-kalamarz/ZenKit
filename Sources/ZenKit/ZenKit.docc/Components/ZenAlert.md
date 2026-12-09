# ``ZenKit/ZenAlert``

A tinted alert with an optional title, an action button and a dismiss button.

@Video(source: "demo-alert", poster: "demo-alert-poster", alt: "ZenAlert in critical, warning and success tones")

## Overview

Use ``ZenAlert`` when a message needs a title or a follow-up action; use ``ZenStatusBanner`` for a plain one-liner and ``ZenCallout`` for neutral hints. The `tone` is a `ZenBannerTone`. Pass a ``ZenAlertAction`` for a button and `onDismiss` to show a close button. Button presses give haptic feedback through `ZenTheme.haptics`, and tone changes animate unless Reduce Motion is on.

### Example

```swift
ZenAlert(
    tone: .critical,
    title: "Payment failed",
    message: "Your card ending in 4242 was declined.",
    action: ZenAlertAction("Update billing") {},
    onDismiss: {}
)
```
