# ``ZenKit/ZenSelectCard``

A tappable card that represents one choice in a group.

@Video(source: "demo-selectCard", poster: "demo-selectCard-poster", alt: "ZenSelectCard options being selected")

## Overview

Use it when each option needs a title, a description and optionally an icon, such as plan or feature pickers. You own the selection state and pass `isSelected` and an action. For a ready-made group see ``ZenRadioGroup`` with the `.card` appearance.

### Example

```swift
@State private var plan = "Plus"

ZenSelectCard(
    title: "Pro",
    subtitle: "For growing businesses.",
    isSelected: plan == "Pro"
) {
    plan = "Pro"
}
```
