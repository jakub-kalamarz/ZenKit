import SwiftUI
import ZenKit

struct RangeInputsShowcaseScreen: View {
    @State private var date = Date()
    @State private var lower = 2
    @State private var upper = 5
    @State private var servings = 4
    @State private var range = "7d"

    var body: some View {
        let start = Calendar.current.date(byAdding: .day, value: -30, to: .now)!
        let end = Calendar.current.date(byAdding: .day, value: 30, to: .now)!

        ShowcaseScreen(title: "Ranges & Steppers") {
            ShowcaseGroup(title: "Week Strip") {
                ZenWeekStrip(selection: $date, in: start...end)
            }

            ShowcaseGroup(title: "Segmented Range Picker") {
                ZenSegmentedRangePicker(selection: $range, options: ["24h", "7d", "28d", "90d"])
            }

            ShowcaseGroup(title: "Clip Selector", subtitle: "Selected \(lower) – \(upper)") {
                ZenClipSelector(lower: $lower, upper: $upper, labels: ["30d", "7d", "24h", "6h", "1h", "now"])
            }

            ShowcaseGroup(title: "Inline Stepper") {
                ZenInlineStepper(value: $servings, in: 1...20) { "\($0) serves" }
            }

            ShowcaseGroup(title: "Control Group") {
                ZenControlGroup(layout: .horizontal) {
                    ZenButton("Edit") {}
                    ZenButton("Duplicate", variant: .secondary) {}
                    ZenButton("Delete", variant: .ghost) {}
                } label: {
                    Text("Actions")
                }
            }
        }
    }
}
