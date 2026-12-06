import Foundation
import PackageDashboardCore
import PackageDashboardService

/// アプリ全体で共有するユースケースとインフラの組み立て。
@MainActor
final class AppEnvironment {
    /// UC-01 ダッシュボード読み込み。
    let loadDashboard: LoadDashboardUseCase

    /// テストやプレビュー向けの明示的組み立て。
    init(loadDashboard: LoadDashboardUseCase) {
        self.loadDashboard = loadDashboard
    }

    /// 本番相当のストアとネットワーク監視で環境を構築する。
    static func live() -> AppEnvironment {
        let store: any LocalDataStore = if let fileStore = try? FileLocalDataStore.defaultStore() {
            fileStore
        } else {
            InMemoryLocalDataStore()
        }
        let connectivity = SystemConnectivityMonitor()
        return AppEnvironment(
            loadDashboard: LoadDashboardUseCase(store: store, connectivity: connectivity),
        )
    }
}
