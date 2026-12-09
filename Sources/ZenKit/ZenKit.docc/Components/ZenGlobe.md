# ``ZenKit/ZenGlobe``

An interactive 3D globe with markers, arcs, country highlighting and fly-to selection.

@Video(source: "demo-globe", poster: "demo-globe-poster", alt: "ZenGlobe")

## Overview

Pass `markers` (``ZenGlobeMarker``) and `arcs` (``ZenGlobeArc``). The globe auto-rotates unless `autoRotate` is false, adapts to light and dark appearance, and reports taps through `onTapLocation`. Bind `selection` to highlight a country and fly to it. Give it an explicit frame height.

### Example

```swift
ZenGlobe(
    markers: [ZenGlobeMarker(latitude: 40.7128, longitude: -74.006, size: 0.07, color: .red)],
    arcs: [ZenGlobeArc(from: (37.7595, -122.4367), to: (40.7128, -74.006))]
)
.frame(height: 280)
```
