import SwiftUI
import ZenKit

struct CalloutShowcaseScreen: View {
    @State private var step = 1

    var body: some View {
        ShowcaseScreen(title: "Callout & Progress") {
            VStack(spacing: ZenSpacing.medium) {
                ZenCallout(icon: "person.2", message: "Members can edit plans and check off items.")
                ZenCallout(icon: "checkmark.circle", message: "All changes saved.", tone: .success)
                ZenCallout(icon: "exclamationmark.triangle", message: "You're approaching your weekly limit.", tone: .warning)
                ZenCallout(icon: "xmark.octagon", message: "This action cannot be undone.", tone: .critical)
            }

            ShowcaseGroup(title: "Segmented Progress", subtitle: "Step \(step) of 5") {
                VStack(spacing: ZenSpacing.medium) {
                    ZenSegmentedProgressBar(current: step, total: 5)
                    HStack {
                        ZenButton("Back", variant: .secondary) { if step > 0 { withAnimation { step -= 1 } } }
                        ZenButton("Next") { if step < 5 { withAnimation { step += 1 } } }
                    }
                }
            }

            ShowcaseGroup(title: "Thinking Indicator") {
                ZenThinkingIndicator(label: "Reviewing your plan")
            }

            ShowcaseGroup(title: "Loading State View") {
                ZenLoadingStateView(message: "Restoring your secure session.")
                    .frame(height: 120)
            }
        }
    }
}
