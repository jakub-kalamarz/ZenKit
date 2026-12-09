import SwiftUI
import ZenKit

struct BadgeShowcaseScreen: View {
    @State private var selectedTag = "Swift"

    var body: some View {
        ShowcaseScreen(title: "Badge") {
            ShowcaseGroup(title: "Tones", subtitle: "Neutral, success, warning, and critical") {
                HStack(spacing: ZenSpacing.small) {
                    ZenBadge("Draft")
                    ZenBadge("Synced", tone: .success)
                    ZenBadge("Review", tone: .warning)
                    ZenBadge("Failed", tone: .critical)
                }
            }

            ShowcaseGroup(title: "Selectable", subtitle: "Tap to toggle selection") {
                HStack(spacing: ZenSpacing.small) {
                    ZenBadge("Swift", isSelected: selectedTag == "Swift") {
                        selectedTag = "Swift"
                    }
                    ZenBadge("SwiftUI", isSelected: selectedTag == "SwiftUI") {
                        selectedTag = "SwiftUI"
                    }
                    ZenBadge("Xcode", isSelected: selectedTag == "Xcode") {
                        selectedTag = "Xcode"
                    }
                }
            }

            ShowcaseGroup(title: "Removable", subtitle: "Badge with remove button") {
                HStack(spacing: ZenSpacing.small) {
                    ZenBadge("Swift", onRemove: {})
                    ZenBadge("Design", tone: .warning, onRemove: {})
                    ZenBadge("iOS", tone: .success, onRemove: {})
                }
            }

            ShowcaseGroup(title: "Selectable + Removable", subtitle: "Combined action and remove") {
                HStack(spacing: ZenSpacing.small) {
                    ZenBadge("Design", tone: .warning, isSelected: true, action: {}, onRemove: {})
                    ZenBadge("Backend", isSelected: false, action: {}, onRemove: {})
                }
            }

            ShowcaseGroup(title: "Icons & Colors", subtitle: "Custom icons and tints") {
                VStack(alignment: .leading, spacing: ZenSpacing.small) {
                    HStack(spacing: ZenSpacing.small) {
                        ZenBadge("Apple", iconSource: .system("apple.logo"))
                        ZenBadge("Swift", iconSource: .hugeIcon(.swift), tint: .orange)
                        ZenBadge("GitHub", iconSource: .hugeIcon(.terminal), tint: .purple)
                    }
                    
                    HStack(spacing: ZenSpacing.small) {
                        ZenBadge("Locked", iconSource: .hugeIcon(.lockFill), tint: .zenTextMuted)
                        ZenBadge("Featured", iconSource: .hugeIcon(.starFill), tint: .yellow)
                        ZenBadge("Custom", tint: .indigo)
                    }
                }
            }
        }
    }
}
