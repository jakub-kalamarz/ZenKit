# ``ZenKit/ZenColorSwatch``

A selectable grid of colour swatches.

@Video(source: "demo-colorSwatch", poster: "demo-colorSwatch-poster", alt: "ZenColorSwatch palettes")

## Overview

Pass a `colors` palette and bind the chosen `selection`. `columns` controls the grid width; use 6 for a compact brand row.

### Example

```swift
@State private var accent: Color = .blue

ZenColorSwatch(selection: $accent, colors: [.red, .orange, .green, .blue, .purple], columns: 5)
```
