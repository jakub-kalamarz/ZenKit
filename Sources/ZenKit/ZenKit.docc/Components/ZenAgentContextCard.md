# ``ZenKit/ZenAgentContextCard``

A tappable card for a source or context item the agent used.

## Overview

Shows the title, excerpt and source label of a ``ZenAgentContextItem``. Tapping calls `onOpen` with the item id so your app can open the document.

### Example

```swift
ZenAgentContextCard(
    item: ZenAgentContextItem(
        id: "context-1",
        title: "Launch brief",
        excerpt: "Prioritize the northern region.",
        sourceLabel: "PDF"
    ),
    onOpen: { id in print(id) }
)
```
