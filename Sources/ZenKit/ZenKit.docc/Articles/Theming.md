# Theming

Change density, corners, typography, colors, motion and haptics for the whole app.

## Overview

Every ZenKit component reads ``ZenTheme/current``. Apply a theme once at launch, before the first view is shown.

@Video(source: "demo-theme", poster: "demo-theme-poster", alt: "Theme preview screen with tokens and typography")

```swift
@main
struct MyApp: App {
    init() {
        ZenTheme.apply(
            ZenTheme(
                density: .compact,
                cornerStyle: .pronounced,
                motion: .standard,
                haptics: .standard
            )
        )
    }

    var body: some Scene {
        WindowGroup { ContentView() }
    }
}
```

### Variable fonts

ZenKit supports variable fonts through `ZenFontSource.variable(_:)`. The font must already be added to the app and registered by the host bundle.

```swift
let displayFont = ZenVariableFont(
    name: "Skia",
    axes: .init(width: 110, opticalSize: 28),
    weights: .init(regular: 420, medium: 520, semibold: 640)
)

let theme = ZenTheme(
    typography: ZenTypography(
        display: .init(source: .variable(displayFont)),
        text: .init(source: .system(.rounded))
    )
)
```

## Topics

### Theme

- ``ZenTheme``
- ``ZenThemeColors``
- ``ZenTypography``
- ``ZenDensity``
- ``ZenCornerStyle``
