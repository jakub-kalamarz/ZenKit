# ``ZenKit/ZenAgentRecommendationCard``

A card presenting an agent recommendation with confidence, alternatives and actions.

## Overview

Shows the title and detail of a ``ZenAgentRecommendation``, a ``ZenProgressBar`` for `confidence` (0 to 1), any alternatives and its action buttons. Actions report their id through `onAction`.

### Example

```swift
ZenAgentRecommendationCard(
    recommendation: ZenAgentRecommendation(
        id: "rec-1",
        title: "Recommended launch",
        detail: "Launch the core assortment in the northern region first.",
        confidence: 0.82,
        actions: [ZenAgentAction(id: "accept", title: "Accept", style: .primary)]
    ),
    onAction: { id in print(id) }
)
```
