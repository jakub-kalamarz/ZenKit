# ``ZenKit/ZenMarkdownText``

Renders Markdown text: paragraphs, headings, lists, quotes, code blocks and dividers.

## Overview

Used by ``ZenAgentChat`` for assistant replies. It also repairs unterminated markup, so a reply cut off mid-stream (an open `**` or code fence) is formatted from the first frame instead of showing raw symbols.

### Example

```swift
ZenMarkdownText("""
## Plan
- **Core** launch first
- Expand after confirmation
""")
```
