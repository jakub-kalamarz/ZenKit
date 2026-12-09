# ``ZenKit/ZenSheetContainer``

The standard layout for modal sheets: navigation title, toolbar slots, content and an optional footer.

@Video(source: "demo-sheet", poster: "demo-sheet-poster", alt: "ZenSheetContainer presentation")

## Overview

Use `ZenSheetContainer` as the root of a `.sheet` so every sheet shares the same title, subtitle and toolbar styling. Provide `toolbarLeading` and `toolbarTrailing` (for example ``ZenSheetCloseButton`` and a primary ``ZenButton``), and an optional `footer`. Choose a detent with `presentationDetents` on the sheet. The container adapts to the newest system glass styling on iOS 26.

### Example

```swift
ZenSheetContainer(
    title: "Invite collaborator",
    subtitle: "Add teammates by email",
    toolbarLeading: { ZenSheetCloseButton { isPresented = false } },
    toolbarTrailing: { ZenButton("Send", variant: .glassProminent, size: .sm) {} }
) {
    ZenFieldGroup {
        ZenField(label: "Email") {
            ZenTextInput(text: $email, prompt: "Email")
        }
    }
}
.presentationDetents([.height(330)])
```
