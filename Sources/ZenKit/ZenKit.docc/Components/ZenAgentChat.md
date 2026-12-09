# ``ZenKit/ZenAgentChat``

A conversation view for AI agents: messages, tool calls, research answers, approvals and an input bar.

@Video(source: "demo-agentWorkspace", poster: "demo-agentWorkspace-poster", alt: "ZenAgentChat workspace")

## Overview

Pass ``ZenAgentMessage`` values made of blocks (text, research, reasoning, tool calls, context, recommendation, approval) and bind the `draft`, `approvalSelections` and `feedbackSelections`. Callbacks (`onSubmit`, `onAction`, `onContextOpen`, `onMessageAction`) hand user intent back to your app. It also supports streaming status and error messages. Use it as the content of a `.static` ``ZenScreen``; it manages its own scrolling and input bar.

Streaming text types in progressively, reasoning and tool rows animate their state, and feedback and approval choices play selection haptics through ``ZenTheme``. Animations respect Reduce Motion.

### Example

```swift
ZenScreen(containerStyle: .static, navigationTitle: "Agent Workspace") {
    ZenAgentChat(
        messages: messages,
        draft: $draft,
        approvalSelections: $approvals,
        feedbackSelections: $feedback,
        prompt: "Ask about the launch plan…",
        onSubmit: submit,
        onAction: handleAction,
        onContextOpen: { _ in },
        onMessageAction: handleMessageAction
    )
}
.zenBackground()
```
