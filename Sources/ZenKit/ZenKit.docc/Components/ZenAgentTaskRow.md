# ``ZenKit/ZenAgentTaskRow``

A row showing an agent task with a status icon, detail and optional progress.

## Overview

Use `ZenAgentTaskRow` for background work that an agent runs, with states queued, running, completed or failed. The state icon change animates unless Reduce Motion is on. For compact inline tool activity inside a conversation use ``ZenAgentToolChip``.

### Example

```swift
ZenAgentTaskRow(task: ZenAgentTask(
    id: "sync",
    title: "Syncing inventory",
    detail: "12 of 40 SKUs",
    state: .running,
    progress: 0.3
))
```
