# Widget Extension template

Drop these two files into a Widget Extension target in your app's Xcode project:

- `ProgressActivityAttributes.swift` — the data shape carried by the Live Activity (must match the plugin's copy byte-for-byte).
- `ProgressLiveActivityWidget.swift` — the SwiftUI views for lock screen + Dynamic Island, plus the `@main WidgetBundle` entry point.

Full setup instructions (creating the target, target-membership rules, deletions of auto-generated files): see the **iOS setup → Add a Widget Extension target** section of the package's main [README.md](../README.md).
