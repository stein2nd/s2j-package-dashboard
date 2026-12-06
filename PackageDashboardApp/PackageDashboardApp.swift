import SwiftUI

/// iOS / iPadOS 向けアプリのエントリポイント。
@main
struct PackageDashboardApp: App {
    private let environment = AppEnvironment.live()

    var body: some Scene {
        WindowGroup {
            ContentView(environment: environment)
        }
    }
}
