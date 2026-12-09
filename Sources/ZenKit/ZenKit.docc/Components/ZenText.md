# ``ZenKit/ZenText``

Semantic text with predefined variants and sizes.

@Video(source: "demo-text", poster: "demo-text-poster", alt: "ZenText variants")

## Overview

Choose a `variant` (heading levels, body, secondary, success, danger, mono) for meaning, and a `size` (xs, sm, base, lg) to scale it. Fonts and colours follow ``ZenTheme``, so prefer `ZenText` over hand-styled `Text` for repeated roles.

### Example

```swift
VStack(alignment: .leading) {
    ZenText("Heading 2", variant: .heading2)
    ZenText("Secondary text", variant: .secondary)
    ZenText("Saved", variant: .success)
}
```
