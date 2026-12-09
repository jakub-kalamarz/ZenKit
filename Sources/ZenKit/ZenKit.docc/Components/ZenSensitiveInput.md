# ``ZenKit/ZenSensitiveInput``

A secret field with a show/hide toggle.

@Video(source: "demo-sensitiveInput", poster: "demo-sensitiveInput-poster", alt: "ZenSensitiveInput revealing and hiding a value")

## Overview

Use it for passwords, API keys and tokens. The value is masked by default and the eye icon reveals it. For a plain secure field inside a form use ``ZenTextInput`` with `kind: .secure`.

### Example

```swift
@State private var apiKey = ""

ZenSensitiveInput(text: $apiKey, placeholder: "API Key", label: "API Key")
```
