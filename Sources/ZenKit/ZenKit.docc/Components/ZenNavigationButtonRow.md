# ``ZenKit/ZenNavigationButtonRow``

A ``ZenNavigationRow`` that performs an action when tapped.

@Video(source: "demo-navigationRow", poster: "demo-navigationRow-poster", alt: "ZenNavigationRow variants")

## Overview

Use ``ZenNavigationButtonRow`` for rows that open a sheet or run a command rather than push a screen (see ``ZenNavigationLink``). It takes the same parameters as ``ZenNavigationRow`` plus an `action`, and has press feedback.

### Example

```swift
ZenNavigationButtonRow(
    title: "Manage subscription",
    leadingIcon: .hugeIcon(.shield),
    action: { showSubscription = true }
)
```
