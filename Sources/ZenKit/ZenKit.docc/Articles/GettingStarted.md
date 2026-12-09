# Getting started

Add ZenKit to your app and build a first screen.

## Overview

ZenKit supports iOS 17 and macOS 14 and later.

### Add the package

```swift
dependencies: [
    .package(url: "https://github.com/jakub-kalamarz/ZenKit.git", branch: "main")
]
```

Then add the `ZenKit` product to your app target and `import ZenKit`.

### Build a screen

Start with ``ZenScreen`` and group content with one surface per area, such as a ``ZenCard`` or a ``ZenSection``. Don't nest cards inside cards.

```swift
import SwiftUI
import ZenKit

struct DashboardView: View {
    var body: some View {
        ZenScreen(navigationTitle: "Dashboard") {
            ZenCard(title: "Welcome") {
                Text("This is your new dashboard.")
                ZenButton("Get Started") {
                    print("Start!")
                }
            }
        }
    }
}
```

### Explore the showcase app

The repository includes a showcase app with every component. Open `ZenKit.xcworkspace` and run the `ZenKitShowcase` scheme. To open a single screen directly, launch the app with `-showcaseScreen <id>`, for example `-showcaseScreen buttons`.

The videos in this documentation come from the showcase app. To record them again, run `scripts/record_demos.sh`.
