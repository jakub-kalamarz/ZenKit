# ``ZenKit/ZenFieldGroup``

A card that stacks several ``ZenField`` rows as one form block.

@Video(source: "demo-field", poster: "demo-field-poster", alt: "ZenField with validation states")

## Overview

`ZenFieldGroup` renders its fields on a single surface with one soft shadow, so a form reads as a stack of cards rather than a long run of controls. Use it inside ``ZenSheetContainer`` or ``ZenFieldSection``. Don't nest a ``ZenCard`` inside it.

### Example

```swift
ZenFieldGroup {
    ZenField(label: "Email", message: "Used for account access") {
        ZenTextInput(text: $email, prompt: "Email")
    }
    ZenField(label: "Display name") {
        ZenTextInput(text: $name, prompt: "Display name")
    }
}
```
