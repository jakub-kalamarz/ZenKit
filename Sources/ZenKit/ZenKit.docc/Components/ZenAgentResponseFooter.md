# ``ZenKit/ZenAgentResponseFooter``

The copy, feedback, source and follow-up actions shown under an agent response.

## Overview

Driven by a ``ZenAgentResponseMetadata``; `allowsCopy` and `allowsFeedback` toggle the buttons. Feedback is a two-way binding to ``ZenAgentFeedback``, and every user action is reported as a ``ZenAgentMessageAction``. Reveal animations respect Reduce Motion.

### Example

```swift
@State private var feedback: ZenAgentFeedback?

ZenAgentResponseFooter(
    metadata: ZenAgentResponseMetadata(followUps: ["Compare suppliers"]),
    feedback: $feedback,
    onAction: { action in print(action) }
)
```
