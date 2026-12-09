# ``ZenKit/ZenLayerCard``

A card whose primary surface overlaps muted secondary or footer panels that peek out above and below.

@Video(source: "demo-layerCard", poster: "demo-layerCard-poster", alt: "ZenLayerCard")

## Overview

Use `ZenLayerCard` for a hero item that has a small contextual header or footer, such as a label above the main content. Choose between the primary-only, `secondary:` and `footer:` initializers. It draws its own layered surfaces, so don't nest a ``ZenCard`` or other bordered surface inside it. (The demo places it inside a titled ``ZenCard`` only to show the title; in production use it directly on the screen.)

### Example

```swift
ZenLayerCard {
    Text("Primary Content")
        .font(.zenBody)
} secondary: {
    Text("Secondary Header")
        .font(.zen(.group, weight: .semibold))
}
```
