# ``ZenKit/ZenSubscriptionCard``

A card summarising a subscription plan with status, detail rows and primary and secondary actions.

@Video(source: "demo-subscription", poster: "demo-subscription-poster", alt: "Subscription card and rows")

## Overview

Use `ZenSubscriptionCard` on account screens to show the active plan, a status chip (`statusTone`), a list of ``ZenSubscriptionCardDetail`` rows and up to two actions. The primary action can show a loading state with `isPrimaryActionLoading`. It is a surface itself: don't wrap it in another ``ZenCard``.

### Example

```swift
ZenSubscriptionCard(
    title: "Zenshi Pro",
    subtitle: "Unlimited sites and widgets are active.",
    statusText: "Pro active",
    statusTone: .success,
    details: [
        ZenSubscriptionCardDetail(id: "access", icon: .hugeIcon(.checkmarkSealFill), title: "Access", value: "Unlimited sites and widgets"),
    ],
    primaryActionTitle: "Manage subscription",
    primaryAction: {}
)
```
