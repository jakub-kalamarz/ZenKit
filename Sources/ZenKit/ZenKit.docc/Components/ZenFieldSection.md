# ``ZenKit/ZenFieldSection``

A titled section that wraps a ``ZenFieldGroup``.

@Video(source: "demo-field", poster: "demo-field-poster", alt: "ZenField with validation states")

## Overview

Use `ZenFieldSection` to give a form block a heading and subtitle, for example "Profile" in a settings form. Put a ``ZenFieldGroup`` inside it.

### Example

```swift
ZenFieldSection(title: "Profile", subtitle: "Update the details shown across your workspace") {
    ZenFieldGroup {
        ZenField(label: "Email") {
            ZenTextInput(text: $email, prompt: "Email")
        }
    }
}
```
