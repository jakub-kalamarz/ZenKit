# ``ZenKit/ZenField``

A form field wrapper that adds a label, helper message and validation state to any input.

@Video(source: "demo-field", poster: "demo-field-poster", alt: "ZenField with validation states")

## Overview

Wrap a control such as ``ZenTextInput`` in `ZenField` to give it a label above and a message below. The `state` (`.normal`, `.focused`, `.invalid`, `.disabled`) colours the message and should match the state passed to the input itself. Stack several fields in a ``ZenFieldGroup`` and organise groups with ``ZenFieldSection``.

State changes animate and respect Reduce Motion.

### Example

```swift
ZenField(
    label: "Handle",
    message: "This handle is already taken.",
    state: .invalid
) {
    ZenTextInput(text: $handle, prompt: "Handle", state: .invalid)
}
```
