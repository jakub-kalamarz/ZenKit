import SwiftUI

public struct ZenAgentTaskRow: View {
    public let task: ZenAgentTask
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    public init(task: ZenAgentTask) {
        self.task = task
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: ZenSpacing.xSmall) {
            HStack(spacing: ZenSpacing.small) {
                statusIcon
                VStack(alignment: .leading, spacing: 2) {
                    Text(task.title)
                        .font(.zen(.group, weight: .semibold))
                        .foregroundStyle(Color.zenTextPrimary)
                    if let detail = task.detail {
                        Text(detail)
                            .font(.zenGroup)
                            .foregroundStyle(Color.zenTextMuted)
                    }
                }
                Spacer(minLength: 0)
                Text(statusTitle)
                    .font(.zenGroup)
                    .foregroundStyle(statusColor)
            }
            if let progress = task.progress {
                ZenProgressBar(progress: min(max(progress, 0), 1))
            }
        }
        .animation(ZenMotionPolicy.animation(.zenSnappy, reduceMotion: reduceMotion), value: task.state)
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder private var statusIcon: some View {
        switch task.state {
        case .running: ZenSpinner(size: .small).transition(Self.iconTransition)
        case .queued: ZenIcon(icon: .clock, size: 14).foregroundStyle(Color.zenTextMuted).transition(Self.iconTransition)
        case .completed: ZenIcon(icon: .checkmarkCircleFill, size: 14).foregroundStyle(Color.zenSuccess).transition(Self.iconTransition)
        case .failed: ZenIcon(icon: .exclamationmarkTriangleFill, size: 14).foregroundStyle(Color.zenCritical).transition(Self.iconTransition)
        }
    }

    fileprivate static let iconTransition = AnyTransition.scale(scale: 0.5).combined(with: .opacity)

    private var statusTitle: String {
        switch task.state {
        case .queued: String(localized: "Queued", bundle: .module)
        case .running: String(localized: "Running", bundle: .module)
        case .completed: String(localized: "Completed", bundle: .module)
        case .failed: String(localized: "Failed", bundle: .module)
        }
    }

    private var statusColor: Color {
        switch task.state { case .queued: .zenTextMuted; case .running: .zenPrimary; case .completed: .zenSuccess; case .failed: .zenCritical }
    }
}

public struct ZenAgentToolChip: View {
    public let toolCall: ZenAgentToolCall
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    public init(toolCall: ZenAgentToolCall) { self.toolCall = toolCall }

    public var body: some View {
        HStack(spacing: ZenSpacing.xSmall) {
            stateSymbol
            Text(toolCall.title)
                .font(.zen(.group, weight: .semibold))
                .foregroundStyle(Color.zenTextPrimary)
                .lineLimit(1)
            if let detail = toolCall.detail {
                Text(detail)
                    .font(.zenGroup)
                    .foregroundStyle(Color.zenTextMuted)
                    .lineLimit(1)
            }
        }
        .padding(.horizontal, ZenSpacing.small)
        .frame(minHeight: 32)
        .background(Color.zenSurfaceMuted)
        .clipShape(.capsule)
        .overlay { Capsule().strokeBorder(Color.zenBorderSubtle, lineWidth: 1) }
        .animation(ZenMotionPolicy.animation(.zenSnappy, reduceMotion: reduceMotion), value: toolCall.state)
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder private var stateSymbol: some View {
        switch toolCall.state {
        case .running:
            ZenSpinner(size: .small).transition(ZenAgentTaskRow.iconTransition)
        case .queued:
            ZenIcon(icon: .clock, size: 11).foregroundStyle(Color.zenTextMuted).transition(ZenAgentTaskRow.iconTransition)
        case .completed:
            ZenIcon(icon: .checkmark, size: 11).foregroundStyle(Color.zenSuccess).transition(ZenAgentTaskRow.iconTransition)
        case .failed:
            ZenIcon(icon: .exclamationmark, size: 11).foregroundStyle(Color.zenCritical).transition(ZenAgentTaskRow.iconTransition)
        }
    }
}
