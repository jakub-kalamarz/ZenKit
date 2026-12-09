# ``ZenKit/ZenBackgroundView``

The themed background fill, or a custom background set with zenBackgroundView(_:).

## Overview

Renders the background from ``ZenTheme`` and fills the safe area. Inject your own with the `zenBackgroundView(_:)` modifier, and every ``ZenScreen`` below it uses that view.

### Example

```swift
MyRootView()
    .zenBackgroundView(LinearGradient(colors: [.indigo, .black], startPoint: .top, endPoint: .bottom))
```
