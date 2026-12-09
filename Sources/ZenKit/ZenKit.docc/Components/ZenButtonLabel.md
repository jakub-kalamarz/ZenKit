# ``ZenKit/ZenButtonLabel``

The visual style of a ``ZenButton`` as a non-interactive view.

@Video(source: "demo-buttonLabel", poster: "demo-buttonLabel-poster", alt: "ZenButtonLabel variants")

## Overview

Use `ZenButtonLabel` when the tappable element is provided by something else, for example a `NavigationLink` or `Menu`, and you want it to look like a ``ZenButton``. It supports the same variants (`.default`, `.outline`, `.secondary`, `.ghost`, `.destructive`, `.link`) and sizes (`.sm`, `.default`, `.lg`, `.icon`), plus `fullWidth` and leading or trailing icons. It has no press handling of its own. For a real button use ``ZenButton``.

### Example

```swift
ZenButtonLabel("Outline", variant: .outline)
ZenButtonLabel("Next", trailingIcon: .init(systemName: "arrow.right"))
ZenButtonLabel(variant: .secondary, size: .icon) {
    ZenIcon(icon: .plus)
}
```
