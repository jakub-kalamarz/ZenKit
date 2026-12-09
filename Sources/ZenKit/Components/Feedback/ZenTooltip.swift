import SwiftUI

public struct ZenTooltip<Trigger: View>: View {
    private let text: String
    private let trigger: Trigger
    @Environment(\.zenHapticsOverride) private var hapticsOverride
    @State private var isShowing = false

    public init(
        _ text: String,
        @ViewBuilder trigger: () -> Trigger
    ) {
        self.text = text
        self.trigger = trigger()
    }

    public var body: some View {
        #if DEBUG
        #endif
        trigger
            #if os(macOS)
            .help(text)
            #else
            .onLongPressGesture(minimumDuration: 0.5) {
                ZenHapticEngine.perform(.selectionChange, haptics: hapticsOverride)
                isShowing = true
            }
            .popover(isPresented: $isShowing) {
                Text(text)
                    .font(.zenBody2)
                    .foregroundStyle(Color.zenTextPrimary)
                    .padding(.horizontal, ZenSpacing.small)
                    .padding(.vertical, ZenSpacing.xSmall)
                    .presentationCompactAdaptation(.popover)
            }
            #endif
    }
}

#Preview("ZenTooltip") {
    ZenTooltip("This is a helpful tooltip") {
        ZenIcon(icon: .questionmarkCircle)
            .foregroundStyle(Color.zenTextMuted)
    }
    .padding()
}
