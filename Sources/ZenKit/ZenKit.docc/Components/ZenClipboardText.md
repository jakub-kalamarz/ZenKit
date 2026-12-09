# ``ZenKit/ZenClipboardText``

A monospaced text value with a copy-to-clipboard button.

@Video(source: "demo-clipboardText", poster: "demo-clipboardText-poster", alt: "ZenClipboardText")

## Overview

Use `ZenClipboardText` for keys, IP addresses and commands that users copy. Tapping copy places the text on the pasteboard, plays a button-press haptic through ``ZenTheme`` and shows a brief confirmation. For multi-line code use ``ZenCodeBlock``.

### Example

```swift
ZenClipboardText("sk-proj-abc123def456")
```
