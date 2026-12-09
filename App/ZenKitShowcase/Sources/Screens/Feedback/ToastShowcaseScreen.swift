import SwiftUI
import ZenKit

struct ToastShowcaseScreen: View {
    @StateObject private var center = ZenToastCenter()

    var body: some View {
        ShowcaseScreen(title: "Toast") {
            ShowcaseGroup(title: "Tones", subtitle: "Tap to stack a toast") {
                VStack(spacing: ZenSpacing.small) {
                    ZenButton("Success", fullWidth: true) {
                        center.success("Deployed successfully", message: "Your Worker is now live.")
                    }
                    ZenButton("Warning", variant: .secondary, fullWidth: true) {
                        center.warning("Rate limit warning", message: "You're approaching your API quota.")
                    }
                    ZenButton("Error", variant: .secondary, fullWidth: true) {
                        center.error("Sync failed", message: "Check your connection and try again.")
                    }
                    ZenButton("Info", variant: .secondary, fullWidth: true) {
                        center.info("New release available", message: "Version 2.4 is ready to install.")
                    }
                }
            }
        }
        .overlay { ZenToastHost(center: center, edge: .bottom) }
    }
}
