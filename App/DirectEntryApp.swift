import SwiftUI

/// Containing app only: it carries the AutoFill Credential Provider extension and tells the operator how to enable it.
@main struct DirectEntryApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(alignment: .leading, spacing: 12) {
                Text("BellTeam Direct Entry").font(.title2.bold())
                Text("Enable this app under Settings > General > AutoFill & Passwords (macOS: System Settings > Passwords > AutoFill) and enroll the device once in the AutoFill sheet.")
                Text("It only answers a pending BellTeam direct-entry request that a one-use grant approved.").foregroundStyle(.secondary)
            }.padding(24)
        }
    }
}
