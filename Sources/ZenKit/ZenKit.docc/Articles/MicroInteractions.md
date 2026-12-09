# Micro-interactions

Press feedback, animated selection and haptics that share one motion language.

## Overview

Interactive ZenKit components respond to touch without extra code:

- **Press feedback:** buttons, rows, links, breadcrumbs and cards scale down slightly or highlight while pressed.
- **Selection:** radio groups, segmented controls, week strips, table of contents and sidebars animate their selection indicator and play a selection haptic.
- **Validation:** ``ZenTextInput`` shakes and plays an error haptic when its state becomes `.invalid`.
- **Thresholds:** ``ZenSwipeRow`` plays a haptic when a swipe crosses the action threshold, and again if it crosses back.
- **Outcomes:** copy actions in ``ZenClipboardText`` and ``ZenCodeBlock`` swap to a checkmark. Numbers in ``ZenStatTile``, ``ZenDelta`` and ``ZenMeter`` roll to their new value, and progress bars animate their fill.
- **Overlays and banners:** ``ZenAlert``, ``ZenCallout`` and ``ZenStatusBanner`` fade and slide in. Wrap the state change that shows them in `withAnimation` so the transition plays.

@Video(source: "demo-swipeRow", poster: "demo-swipeRow-poster", alt: "Swipe row revealing archive and delete actions")

### Haptics

Haptics follow ``ZenTheme/haptics``. Use ``ZenHaptics/standard``, ``ZenHaptics/reduced`` or ``ZenHaptics/off``, or build your own ``ZenHaptics`` to map each event to a feedback. To override haptics for one part of the screen, use `zenHaptics(_:)`.

```swift
Form {
    ZenToggle("Sounds", isOn: $sounds)
}
.zenHaptics(.reduced)
```

Haptics fire only for user actions, never when a value changes in code.

### Motion

Animations are skipped when the system Reduce Motion setting is on, or when the theme uses ``ZenMotion/reduced``.
