import PackageDashboardUIComponents
import SwiftUI

/// 起動時のルート。サイドバー / 詳細の配置は `PackageDashboardRootView` に委譲する。
struct ContentView: View {
    /// 依存性注入済みのアプリ環境。
    let environment: AppEnvironment

    var body: some View {
        PackageDashboardRootView(
            loadDashboard: environment.loadDashboard,
            about: AboutConfiguration(
                markdown: PackageDashboardAbout.markdown,
                licenseResourceName: PackageDashboardAbout.licenseResourceName,
                acknowledgementsResourceName: PackageDashboardAbout.acknowledgementsResourceName,
                primaryLinkTitle: PackageDashboardAbout.primaryLinkTitle,
                primaryLinkURL: PackageDashboardAbout.primaryLinkURL,
            ),
        )
    }
}
