import PackageDashboardCore
import SwiftUI

/// サイドバー + 詳細のルート `NavigationSplitView`。
public struct PackageDashboardRootView: View {
    @State private var selection: AppSection? = .dashboard
    @State private var dashboardModel: DashboardViewModel
    private let about: AboutConfiguration?

    /// - Parameters:
    ///   - loadDashboard: ダッシュボード用 UC-01。
    ///   - about: 省略時は設定に About 導線を出さない。
    public init(loadDashboard: LoadDashboardUseCase, about: AboutConfiguration? = nil) {
        self.about = about
        _dashboardModel = State(initialValue: DashboardViewModel(loadDashboard: loadDashboard))
    }

    public var body: some View {
        NavigationSplitView {
            List(AppSection.allCases, selection: $selection) { section in
                Label(section.title, systemImage: section.systemImage)
                    .tag(section)
            }
            .navigationTitle(L10n.tr("app.name"))
        } detail: {
            detailView
        }
    }

    @ViewBuilder
    private var detailView: some View {
        switch selection ?? .dashboard {
        case .dashboard:
            NavigationStack {
                DashboardView(model: dashboardModel)
            }
        case .packages:
            NavigationStack {
                PackagesPlaceholderView()
            }
        case .statistics:
            NavigationStack {
                StatisticsPlaceholderView()
            }
        case .settings:
            NavigationStack {
                SettingsView(about: about)
            }
        }
    }
}
