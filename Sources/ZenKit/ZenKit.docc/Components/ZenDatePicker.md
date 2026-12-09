# ``ZenKit/ZenDatePicker``

A labeled date and time picker.

@Video(source: "demo-datePicker", poster: "demo-datePicker-poster", alt: "ZenDatePicker choosing a date and time")

## Overview

Use it for dates, times or both by setting `displayedComponents`. It wraps the system picker in the ZenKit field style.

### Example

```swift
@State private var reminder = Date()

ZenDatePicker("Reminder", selection: $reminder, displayedComponents: [.date, .hourAndMinute])
```
