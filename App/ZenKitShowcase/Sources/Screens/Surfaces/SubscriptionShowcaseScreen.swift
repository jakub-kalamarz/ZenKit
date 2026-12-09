import SwiftUI
import ZenKit

struct SubscriptionShowcaseScreen: View {
    var body: some View {
        ShowcaseScreen(title: "Subscription & Rows") {
            ZenSubscriptionCard(
                title: "Zenshi Pro",
                subtitle: "Unlimited sites and widgets are active.",
                statusText: "Pro active",
                statusTone: .success,
                details: [
                    ZenSubscriptionCardDetail(id: "access", icon: .hugeIcon(.checkmarkSealFill), title: "Access", value: "Unlimited sites and widgets"),
                ],
                primaryActionTitle: "Manage subscription",
                primaryActionIcon: .hugeIcon(.arrowUpForwardApp),
                primaryAction: {},
                secondaryActionTitle: "Refresh",
                secondaryActionIcon: .hugeIcon(.arrowClockwise),
                secondaryAction: {}
            )

            VStack(spacing: ZenSpacing.small) {
                ZenNavigationButtonRow(title: "Account", subtitle: "Profile, email, and devices", leadingIcon: .hugeIcon(.personCircleFill), iconColor: .blue, action: {})
                ZenNavigationButtonRow(title: "Language", leadingIcon: .hugeIcon(.globe), action: {}) {
                    Text("English")
                }
            }

            ZenCard {
                ZenSettingGroup {
                    ZenNavigationRow(title: "Notifications", subtitle: "Manage alerts")
                    ZenNavigationRow(title: "Language") { Text("English") }
                }
            }

            ShowcaseGroup(title: "Icon Badge") {
                HStack(spacing: ZenSpacing.small) {
                    ZenIconBadge(icon: .personCircleFill, color: .blue)
                    ZenIconBadge(icon: .bellFill, color: .red)
                    ZenIconBadge(icon: .shieldFill, color: .green)
                    ZenIconBadge(icon: .globe, color: .cyan)
                    ZenIconBadge(icon: .paintpaletteFill, color: .purple)
                }
            }
        }
    }
}
