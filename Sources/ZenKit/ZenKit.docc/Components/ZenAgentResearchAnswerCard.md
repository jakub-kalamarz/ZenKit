# ``ZenKit/ZenAgentResearchAnswerCard``

A research answer with a summary, source list and follow-up suggestions.

## Overview

Renders a ``ZenAgentResearchAnswer``: selectable summary text, sources with their host, and follow-up prompts. Tapping a follow-up calls `onFollowUp` with its text.

### Example

```swift
ZenAgentResearchAnswerCard(
    answer: ZenAgentResearchAnswer(
        id: "research-1",
        summary: "Inventory supports a staged northern-region launch.",
        sources: [.init(id: "s1", title: "Inventory report", host: "example.com")],
        followUps: ["Compare suppliers"]
    ),
    onFollowUp: { prompt in print(prompt) }
)
```
