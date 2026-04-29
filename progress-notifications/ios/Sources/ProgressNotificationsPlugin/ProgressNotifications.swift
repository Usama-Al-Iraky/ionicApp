import Foundation
import ActivityKit

public enum ProgressNotificationError: LocalizedError {
    case unsupportedOS
    case activitiesDisabled
    case activityNotFound(Int)
    case requestFailed(Error)

    public var errorDescription: String? {
        switch self {
        case .unsupportedOS:
            return "Live Activities require iOS 16.2 or later."
        case .activitiesDisabled:
            return "Live Activities are disabled. Enable them in Settings → <App> → Live Activities."
        case .activityNotFound(let id):
            return "No Live Activity is currently running for id \(id)."
        case .requestFailed(let error):
            return "Live Activity request failed: \(error.localizedDescription)"
        }
    }
}

@objc public class ProgressNotifications: NSObject {

    private var activities: [Int: Any] = [:]

    public func show(
        id: Int,
        title: String,
        subtitle: String,
        body: String,
        icon: String,
        completion: @escaping (Error?) -> Void
    ) {
        guard #available(iOS 16.2, *) else {
            completion(ProgressNotificationError.unsupportedOS)
            return
        }
        guard ActivityAuthorizationInfo().areActivitiesEnabled else {
            completion(ProgressNotificationError.activitiesDisabled)
            return
        }

        let attributes = ProgressActivityAttributes(id: id)
        let initialState = ProgressActivityAttributes.ContentState(
            progress: 0,
            title: title,
            subtitle: subtitle,
            body: body,
            icon: icon,
            isComplete: false
        )
        do {
            let activity = try Activity.request(
                attributes: attributes,
                content: .init(state: initialState, staleDate: nil),
                pushType: nil
            )
            activities[id] = activity
            completion(nil)
        } catch {
            completion(ProgressNotificationError.requestFailed(error))
        }
    }

    public func update(
        id: Int,
        progress: Int,
        title: String?,
        subtitle: String?,
        body: String?,
        completion: @escaping (Error?) -> Void
    ) {
        guard #available(iOS 16.2, *) else {
            completion(ProgressNotificationError.unsupportedOS)
            return
        }
        guard let activity = activities[id] as? Activity<ProgressActivityAttributes> else {
            completion(ProgressNotificationError.activityNotFound(id))
            return
        }

        let current = activity.content.state
        let next = ProgressActivityAttributes.ContentState(
            progress: progress,
            title: title ?? current.title,
            subtitle: subtitle ?? current.subtitle,
            body: body ?? current.body,
            icon: current.icon,
            isComplete: false
        )
        Task {
            await activity.update(.init(state: next, staleDate: nil))
            completion(nil)
        }
    }

    public func complete(
        id: Int,
        title: String?,
        subtitle: String?,
        body: String?,
        icon: String?,
        completion: @escaping (Error?) -> Void
    ) {
        guard #available(iOS 16.2, *) else {
            completion(ProgressNotificationError.unsupportedOS)
            return
        }
        guard let activity = activities[id] as? Activity<ProgressActivityAttributes> else {
            completion(ProgressNotificationError.activityNotFound(id))
            return
        }

        let current = activity.content.state
        let final = ProgressActivityAttributes.ContentState(
            progress: 100,
            title: title ?? current.title,
            subtitle: subtitle ?? current.subtitle,
            body: body ?? current.body,
            icon: icon ?? current.icon,
            isComplete: true
        )
        Task {
            await activity.end(.init(state: final, staleDate: nil), dismissalPolicy: .default)
            activities.removeValue(forKey: id)
            completion(nil)
        }
    }
}
