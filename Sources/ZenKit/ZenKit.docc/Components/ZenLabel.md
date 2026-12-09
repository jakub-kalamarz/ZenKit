# ``ZenKit/ZenLabel``

A form label with required, optional and tooltip affordances.

@Video(source: "demo-label", poster: "demo-label-poster", alt: "ZenLabel variants with required, optional and tooltip")

## Overview

Use it above custom inputs to name them. Mark fields with `isRequired` or `isOptional`, and add a `tooltip` for an info icon with extra explanation.

### Example

```swift
ZenLabel("Password", isRequired: true)
ZenLabel("API Key", tooltip: "Your unique API key for authentication")
```
