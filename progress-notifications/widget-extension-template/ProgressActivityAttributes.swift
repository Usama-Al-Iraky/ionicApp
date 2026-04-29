import Foundation
import ActivityKit

// IMPORTANT: This struct must stay byte-for-byte identical to
// progress-notifications/ios/Sources/ProgressNotificationsPlugin/ProgressActivityAttributes.swift
// ActivityKit matches the two sides via Codable serialization, so any divergence
// in field names or types will silently break the Live Activity.

struct ProgressActivityAttributes: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        var progress: Int
        var title: String
        var subtitle: String
        var body: String
        var icon: String
        var isComplete: Bool
    }

    var id: Int
}
