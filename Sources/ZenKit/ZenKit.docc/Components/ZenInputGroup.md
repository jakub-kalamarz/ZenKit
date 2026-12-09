# ``ZenKit/ZenInputGroup``

A text field with leading and trailing addon views.

@Video(source: "demo-inputGroup", poster: "demo-inputGroup-poster", alt: "ZenInputGroup with leading and trailing addons")

## Overview

Use it for values with a prefix or suffix, such as URLs or currency amounts. Both addons are view builders; return `EmptyView()` for an unused side.

### Example

```swift
@State private var amount = ""

ZenInputGroup(text: $amount, placeholder: "0.00") {
    Text("$").padding(.leading, 12)
} trailing: {
    Text("USD").padding(.trailing, 12)
}
```
