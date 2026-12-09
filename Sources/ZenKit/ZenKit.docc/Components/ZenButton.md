# ``ZenKit/ZenButton``

A button with default, outline, secondary, ghost and destructive variants.

@Video(source: "demo-buttons", poster: "demo-buttons-poster", alt: "ZenButton variants being pressed")

## Overview

Use it for primary and secondary actions. Pick a `variant`, a `size`, and optionally `isLoading` or `fullWidth`. Press feedback and haptics come from the button style and respect Reduce Motion. For a custom label, see ``ZenButtonTextLabel``.

### Example

```swift
ZenButton("Default") {}
ZenButton("Outline", variant: .outline) {}
ZenButton("Destructive", variant: .destructive) {}
ZenButton("Saving", isLoading: true) {}
ZenButton("Full Width", size: .lg, fullWidth: true) {}
```
