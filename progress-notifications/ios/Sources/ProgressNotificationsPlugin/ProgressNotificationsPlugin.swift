import Foundation
import Capacitor

@objc(ProgressNotificationsPlugin)
public class ProgressNotificationsPlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "ProgressNotificationsPlugin"
    public let jsName = "ProgressNotification"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "show", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "update", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "complete", returnType: CAPPluginReturnPromise)
    ]
    private let implementation = ProgressNotifications()

    @objc func show(_ call: CAPPluginCall) {
        let id = call.getInt("id") ?? 1
        let title = call.getString("title") ?? "Downloading..."
        let subtitle = call.getString("subtitle") ?? ""
        let body = call.getString("body") ?? ""
        let icon = call.getString("icon") ?? "arrow.down.circle.fill"

        implementation.show(id: id, title: title, subtitle: subtitle, body: body, icon: icon) { error in
            if let error = error {
                call.reject(error.localizedDescription)
            } else {
                call.resolve()
            }
        }
    }

    @objc func update(_ call: CAPPluginCall) {
        let id = call.getInt("id") ?? 1
        let progress = call.getInt("progress") ?? 0
        let title = call.getString("title")
        let subtitle = call.getString("subtitle")
        let body = call.getString("body")

        implementation.update(id: id, progress: progress, title: title, subtitle: subtitle, body: body) { error in
            if let error = error {
                call.reject(error.localizedDescription)
            } else {
                call.resolve()
            }
        }
    }

    @objc func complete(_ call: CAPPluginCall) {
        let id = call.getInt("id") ?? 1
        let title = call.getString("title")
        let subtitle = call.getString("subtitle")
        let body = call.getString("body")
        let icon = call.getString("icon")

        implementation.complete(id: id, title: title, subtitle: subtitle, body: body, icon: icon) { error in
            if let error = error {
                call.reject(error.localizedDescription)
            } else {
                call.resolve()
            }
        }
    }
}
