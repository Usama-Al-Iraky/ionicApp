import ActivityKit
import WidgetKit
import SwiftUI

struct ProgressLiveActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: ProgressActivityAttributes.self) { context in
            // Lock-screen / banner UI
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .center, spacing: 10) {
                    Image(systemName: context.state.isComplete ? "checkmark.circle.fill" : iconName(context.state.icon))
                        .foregroundColor(context.state.isComplete ? .green : .blue)
                        .font(.title2)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(context.state.title)
                            .font(.headline)
                            .lineLimit(1)
                        if !context.state.subtitle.isEmpty {
                            Text(context.state.subtitle)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .lineLimit(1)
                        }
                    }
                    Spacer()
                    Text("\(context.state.progress)%")
                        .font(.headline)
                        .monospacedDigit()
                }
                ProgressView(value: Double(context.state.progress), total: 100)
                    .tint(context.state.isComplete ? .green : .blue)
                if !context.state.body.isEmpty {
                    Text(context.state.body)
                        .font(.footnote)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
            }
            .padding()
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Image(systemName: context.state.isComplete ? "checkmark.circle.fill" : iconName(context.state.icon))
                        .foregroundColor(context.state.isComplete ? .green : .blue)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("\(context.state.progress)%")
                        .monospacedDigit()
                        .font(.headline)
                }
                DynamicIslandExpandedRegion(.center) {
                    VStack(spacing: 0) {
                        Text(context.state.title)
                            .font(.headline)
                            .lineLimit(1)
                        if !context.state.subtitle.isEmpty {
                            Text(context.state.subtitle)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .lineLimit(1)
                        }
                    }
                }
                DynamicIslandExpandedRegion(.bottom) {
                    ProgressView(value: Double(context.state.progress), total: 100)
                        .tint(context.state.isComplete ? .green : .blue)
                }
            } compactLeading: {
                Image(systemName: context.state.isComplete ? "checkmark.circle.fill" : iconName(context.state.icon))
                    .foregroundColor(context.state.isComplete ? .green : .blue)
            } compactTrailing: {
                Text("\(context.state.progress)%")
                    .monospacedDigit()
            } minimal: {
                Text("\(context.state.progress)")
                    .monospacedDigit()
            }
        }
    }

    /// Falls back to a default symbol if the JS side passed an empty string or an
    /// invalid SF Symbol name. SwiftUI's Image(systemName:) with an unknown name
    /// renders as blank, so we coerce empty here; bad names are the caller's problem.
    private func iconName(_ raw: String) -> String {
        raw.isEmpty ? "arrow.down.circle.fill" : raw
    }
}

@main
struct ProgressWidgetBundle: WidgetBundle {
    var body: some Widget {
        ProgressLiveActivityWidget()
    }
}
