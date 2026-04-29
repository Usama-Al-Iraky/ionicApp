import Foundation
import ActivityKit

@available(iOS 16.2, *)
public struct ProgressActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        public var progress: Int
        public var title: String
        public var subtitle: String
        public var body: String
        public var icon: String
        public var isComplete: Bool

        public init(progress: Int, title: String, subtitle: String, body: String, icon: String, isComplete: Bool) {
            self.progress = progress
            self.title = title
            self.subtitle = subtitle
            self.body = body
            self.icon = icon
            self.isComplete = isComplete
        }
    }

    public var id: Int

    public init(id: Int) {
        self.id = id
    }
}
