# ``ZenKit/ZenInputBar``

A composer bar with an expanding text field and a submit button.

@Video(source: "demo-textInput", poster: "demo-textInput-poster", alt: "ZenInputBar composer sending a message")

## Overview

Use it for chat and reply composers. It grows with its content (unless `submitsOnReturn` is set, which keeps it single-line and sends on Return) and shows a loading state while a message is sending. It supports `.standard` and `.glass` appearances.

### Example

```swift
@State private var message = ""

ZenInputBar(
    text: $message,
    prompt: "Ask anything...",
    submitsOnReturn: true
) {
    // send message
}
```
