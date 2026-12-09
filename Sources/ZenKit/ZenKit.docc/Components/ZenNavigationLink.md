# ``ZenKit/ZenNavigationLink``

A `NavigationLink` with ZenKit press feedback that keeps the screen title context.

@Video(source: "demo-navigationRow", poster: "demo-navigationRow-poster", alt: "ZenNavigationRow used as link labels")

## Overview

Use ``ZenNavigationLink`` to push a destination from a row; its label is typically a ``ZenNavigationRow``. For an action instead of a push use ``ZenNavigationButtonRow``.

### Example

```swift
ZenNavigationLink {
    AccountScreen()
} label: {
    ZenNavigationRow(title: "Account", leadingIcon: .hugeIcon(.personCircle))
}
```
