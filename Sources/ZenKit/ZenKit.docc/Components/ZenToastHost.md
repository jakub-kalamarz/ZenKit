# ``ZenKit/ZenToastHost``

The overlay that renders and animates the toasts of a ``ZenToastCenter``.

@Video(source: "demo-toast", poster: "demo-toast-poster", alt: "Toasts stacking at the bottom of the screen")

## Overview

Add ``ZenToastHost`` once, as an overlay, then trigger toasts from a ``ZenToastCenter``: `success`, `warning`, `error`, `info`, `loading`, `activity`, plus `update` and `dismiss` for toasts that change over time. The global `toast` client (``ZenToastClient``) wraps `ZenToastCenter.shared` for call-site brevity. Toasts stack, expand, can be dragged away, and play tone-matched haptics; entry animations are skipped with Reduce Motion. Pick the edge with `ZenToastHostEdge`.

### Example

```swift
struct ContentView: View {
    @StateObject private var center = ZenToastCenter()

    var body: some View {
        ZenButton("Deploy") {
            center.success("Deployed successfully", message: "Your Worker is now live.")
        }
        .overlay { ZenToastHost(center: center, edge: .bottom) }
    }
}
// With the shared center: ZenToastHost(), then toast.error("Sync failed")
```
