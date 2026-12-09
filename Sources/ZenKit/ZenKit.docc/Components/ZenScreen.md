# ``ZenKit/ZenScreen``

The standard screen container: background, navigation title, scrolling and refresh.

## Overview

Wrap every screen in `ZenScreen` so it gets the themed background, title handling and scroll edge effects. `containerStyle` selects `.scroll`, `.scrollBottomAnchored` (chat), `.list` (rows and sections) or `.static` (full-height content). Provide `onRefresh` for pull-to-refresh, a `backButton`, and an optional `header` such as ``ZenScreenHeader``.

### Example

```swift
ZenScreen(
    containerStyle: .list,
    navigationTitle: ZenScreenTitle("Settings")
) {
    ZenSection {
        Text("Rows go here")
    } header: {
        ZenSectionHeader { Text("Workspace") }
    }
}
```
