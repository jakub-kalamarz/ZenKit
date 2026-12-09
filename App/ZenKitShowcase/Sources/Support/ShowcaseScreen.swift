import SwiftUI
import ZenKit

struct ShowcaseScreen<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content

    var body: some View {
        ZenScreen(navigationTitle: title) {
            content
                .padding(.horizontal, ZenSpacing.large)
        }
    }
}

/// Flat demo group: a heading over content, no surface of its own, so the component
/// shown inside is the only card on screen (avoids card-in-card).
struct ShowcaseGroup<Content: View>: View {
    let title: String
    var subtitle: String? = nil
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: ZenSpacing.medium) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.zen(.body, weight: .semibold))
                    .foregroundStyle(Color.zenTextStrong)
                if let subtitle {
                    Text(subtitle)
                        .font(.zenBody2)
                        .foregroundStyle(Color.zenTextMuted)
                }
            }
            content
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.bottom, ZenSpacing.medium)
    }
}
