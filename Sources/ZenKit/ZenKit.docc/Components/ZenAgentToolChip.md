# ``ZenKit/ZenAgentToolChip``

A compact chip for a single agent tool call with its state.

## Overview

``ZenAgentChat`` renders one chip per ``ZenAgentToolCall``. Use it directly to show tool activity elsewhere. The state symbol animates unless Reduce Motion is on.

### Example

```swift
ZenAgentToolChip(toolCall: ZenAgentToolCall(
    id: "tool-1",
    title: "Analyze inventory",
    detail: "12 SKUs checked",
    state: .completed
))
```
