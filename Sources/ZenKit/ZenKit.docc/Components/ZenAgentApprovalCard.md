# ``ZenKit/ZenAgentApprovalCard``

A card that asks the user to pick one of several options before the agent continues.

## Overview

Shows the approval title, the selectable options, and the continue and optional skip actions of a ``ZenAgentApproval``. Choosing a different option plays a selection haptic through ``ZenTheme``. Actions report their ids through `onAction`.

### Example

```swift
@State private var selected: String?

ZenAgentApprovalCard(
    approval: ZenAgentApproval(
        id: "approval-1",
        title: "How should the agent proceed?",
        options: [
            .init(id: "core", title: "Core launch", detail: "Northern region first"),
            .init(id: "full", title: "Full launch"),
        ],
        continueAction: ZenAgentAction(id: "continue", title: "Continue", style: .primary)
    ),
    selectedOptionID: $selected,
    onAction: { id in print(id) }
)
```
