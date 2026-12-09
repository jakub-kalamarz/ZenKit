# ``ZenKit/ZenCard``

A themed surface that groups related content, with an optional title, subtitle and footer.

@Video(source: "demo-card", poster: "demo-card-poster", alt: "ZenCard variants")

## Overview

Use `ZenCard` as the single surface behind a group of content on a screen. Pick ``ZenSection`` instead for grouped settings rows, and ``ZenLayerCard`` when you want a stacked, peeking-panel look. A card takes an optional `title`, `subtitle`, `padding`, `cornerRadius`, a custom `background` and a `footer` view; ``ZenCardHeader`` gives it an icon-led header.

One surface layer: don't nest a ``ZenCard``, ``ZenSection`` or other bordered surface inside it. The corner radius and surface colours come from ``ZenTheme``.

### Example

```swift
ZenCard(title: "With Footer", subtitle: "Includes a divider and footer action") {
    ZenInfoCard(title: "Plan", value: "Pro")
} footer: {
    ZenInlineAction("Manage subscription") {}
}
```
