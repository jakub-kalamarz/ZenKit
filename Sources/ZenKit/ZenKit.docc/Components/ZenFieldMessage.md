# ``ZenKit/ZenFieldMessage``

The helper or error text below a ``ZenField`` control.

@Video(source: "demo-field", poster: "demo-field-poster", alt: "ZenField with validation states")

## Overview

`ZenFieldMessage` colours its text from the control state: muted normally, critical for `.invalid`. ``ZenField`` renders it for you; use it directly only for custom layouts.

### Example

```swift
ZenFieldMessage("This handle is already taken.", state: .invalid)
```
