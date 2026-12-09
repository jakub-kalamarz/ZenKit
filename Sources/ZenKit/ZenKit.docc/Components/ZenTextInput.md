# ``ZenKit/ZenTextInput``

A single-line text field with icons, states and helper messages.

@Video(source: "demo-textInput", poster: "demo-textInput-poster", alt: "ZenTextInput in normal, invalid and disabled states")

## Overview

Use it for emails, names and other short text; it supports `.secure` kind, leading icons and a message below the field. Set `state` to `.invalid` to show an error message; the field shakes and buzzes when the value turns invalid, and the shake is skipped under Reduce Motion. For passwords with a reveal toggle use ``ZenSensitiveInput``; for chat composers use ``ZenInputBar``.

### Example

```swift
@State private var email = ""

ZenTextInput(
    text: $email,
    prompt: "Work email",
    state: email.contains("@") ? .normal : .invalid,
    message: "Enter a valid email address."
)
```
