# ``ZenKit/ZenMetricsTableRow``

One data row of a ``ZenMetricsTable``.

@Video(source: "demo-metricsTable", poster: "demo-metricsTable-poster", alt: "ZenMetricsTable")

## Overview

Takes a `title` and a ``ZenMetricsTableValues``; pass `leadingAccessory` for a favicon or icon and a `palette` to recolour the values.

### Example

```swift
ZenMetricsTableRow(
    title: "query2.com",
    values: ZenMetricsTableValues(clicks: "800", impressions: "8K", ctr: "10%", position: "5.6")
)
```
