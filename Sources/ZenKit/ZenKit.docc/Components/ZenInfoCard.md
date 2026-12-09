# ``ZenKit/ZenInfoCard``

A read-only label and value tile, optionally monospaced.

@Video(source: "demo-card", poster: "demo-card-poster", alt: "ZenCard variants")

## Overview

Use `ZenInfoCard` to show a single fact such as a plan name or a token inside a larger container. It is a nested tile: its corner radius adapts to the parent container. Set `monospaced` for identifiers and keys. For editable values use ``ZenField`` with an input instead.

### Example

```swift
ZenInfoCard(title: "Session token", value: "tok_abc123def456ghi789", monospaced: true)
```
