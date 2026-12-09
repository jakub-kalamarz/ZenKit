# ``ZenKit/ZenBackground``

A container that draws the themed (or custom) background behind its content.

## Overview

`ZenBackground` stacks a ``ZenBackgroundView`` behind its content. For ordinary views prefer the `zenBackground()` modifier; ``ZenScreen`` already applies it.

### Example

```swift
ZenBackground {
    Text("Hello")
}
```
