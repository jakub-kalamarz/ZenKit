# ``ZenKit/ZenScreenHeader``

A large title and subtitle block for the top of a screen.

## Overview

Pass it as the `header` of ``ZenScreen`` for sign-in or onboarding style screens that need a big display title above the content.

### Example

```swift
ZenScreen(header: {
    ZenScreenHeader(title: "Welcome back", subtitle: "Sign in to continue.")
}) {
    ZenButton("Continue") {}
}
```
