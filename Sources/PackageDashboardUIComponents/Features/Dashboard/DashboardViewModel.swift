import Foundation
import Observation
import PackageDashboardCore

/// ダッシュボード画面の読み込み状態。
enum DashboardScreenPhase: Equatable {
    case loading
    case loaded(DashboardLoadResult)
    case failed(DashboardFailure)
}

/// ダッシュボード画面の状態と UC-01 呼び出し。
@MainActor
@Observable
final class DashboardViewModel {
    /// 現在の表示フェーズ。
    private(set) var phase: DashboardScreenPhase = .loading
    private let loadDashboard: LoadDashboardUseCase

    /// 利用する UC-01 を注入する。
    init(loadDashboard: LoadDashboardUseCase) {
        self.loadDashboard = loadDashboard
    }

    /// 初回読み込みおよび再試行。
    func load() async {
        phase = .loading
        do {
            let result = try await loadDashboard.execute()
            phase = .loaded(result)
        } catch let failure as DashboardFailure {
            phase = .failed(failure)
        } catch {
            phase = .failed(.underlyingMessage(error.localizedDescription))
        }
    }

    /// プル・トゥ・リフレッシュ用の再読み込み。
    func refresh() async {
        await load()
    }
}
