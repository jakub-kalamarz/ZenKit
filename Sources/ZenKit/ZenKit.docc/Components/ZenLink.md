# ``ZenKit/ZenLink``

A text link that runs an action or opens a URL.

@Video(source: "demo-link", poster: "demo-link-poster", alt: "ZenLink variants")

## Overview

Use ``ZenLink`` for inline text actions. Pick a `ZenLinkVariant`: `.inline`, `.current` (the page you are on) or `.plain`. Initialise with an `action` or a `url`.

### Example

```swift
ZenLink("Inline link", variant: .inline) {}
ZenLink("Visit Example", url: URL(string: "https://example.com")!)
```
