# ``ZenKit/ZenAvatar``

A circular avatar that shows a remote image or a generated beam avatar from a name.

@Video(source: "demo-avatar", poster: "demo-avatar-poster", alt: "ZenAvatar sizes")

## Overview

When `imageURL` is `nil` or fails to load, `ZenAvatar` generates a deterministic avatar from the `name`, so the same person always gets the same colours. `size` defaults to 52pt.

### Example

```swift
HStack {
    ZenAvatar(name: "Alex Morgan", imageURL: nil, size: 40)
    ZenAvatar(name: "Jamie Lee", imageURL: URL(string: "https://example.com/jamie.png"), size: 40)
}
```
