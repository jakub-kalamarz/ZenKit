import SwiftUI
import ZenKit

struct SpinnerShowcaseScreen: View {
    var body: some View {
        ShowcaseScreen(title: "Spinner") {
            ShowcaseGroup(title: "Sizes", subtitle: "Small, medium, and large") {
                HStack(spacing: ZenSpacing.large) {
                    ZenSpinner(size: .small)
                    ZenSpinner(size: .medium)
                    ZenSpinner(size: .large)
                }
            }

            ShowcaseGroup(title: "Tints", subtitle: "Custom and muted tints") {
                HStack(spacing: ZenSpacing.large) {
                    ZenSpinner()
                    ZenSpinner(tint: .zenTextMuted)
                    ZenSpinner(tint: .zenSuccess)
                    ZenSpinner(tint: .zenWarning)
                }
            }

            ShowcaseGroup(title: "Track", subtitle: "With and without track ring") {
                HStack(spacing: ZenSpacing.large) {
                    ZenSpinner(size: .large, showsTrack: true)
                    ZenSpinner(size: .large, showsTrack: false)
                }
            }

            ShowcaseGroup(title: "Loading View", subtitle: "Full loading state with title and message") {
                ZenLoading(title: "Preparing your session", message: "Restoring your secure session.")
                    .frame(height: 160)
            }
        }
    }
}
