# ``ZenKit/ZenCodeBlock``

A monospaced code block with an optional language label, line numbers and copy button.

@Video(source: "demo-codeBlock", poster: "demo-codeBlock-poster", alt: "ZenCodeBlock")

## Overview

Pass the source string and an optional `language`. `showLineNumbers` adds a gutter. The copy button plays a button-press haptic through ``ZenTheme``. For a one-line value see ``ZenClipboardText``.

### Example

```swift
ZenCodeBlock("""
let greeting = "Hello, World!"
print(greeting)
""", language: "Swift", showLineNumbers: true)
```
