import Foundation

/// 端末内のパッケージ関連データへのアクセス境界。
public protocol LocalDataStore: Sendable {
    /// ダッシュボード表示用の統合スナップショットを読む。
    func loadDashboardSnapshot() async throws -> DashboardSnapshot
    /// 管理対象パッケージ一覧を永続化する。
    func saveMyPackages(_ packages: [MyPackage]) async throws
    /// お気に入り一覧を永続化する。
    func saveFavorites(_ favorites: [Favorite]) async throws
}

/// テストやフォールバック用のメモリ上ストア。
public actor InMemoryLocalDataStore: LocalDataStore {
    private var snapshot: DashboardSnapshot

    public init(snapshot: DashboardSnapshot = .empty) {
        self.snapshot = snapshot
    }

    public func loadDashboardSnapshot() async throws -> DashboardSnapshot {
        snapshot
    }

    public func saveMyPackages(_ packages: [MyPackage]) async throws {
        let items = packages.map { PackageListItem(name: $0.packageName) }
        snapshot = DashboardSnapshot(
            myPackages: items,
            favorites: snapshot.favorites,
            statisticsSummary: snapshot.statisticsSummary,
            snapshotFreshness: snapshot.snapshotFreshness,
            lastUpdatedAt: snapshot.lastUpdatedAt,
        )
    }

    public func saveFavorites(_ favorites: [Favorite]) async throws {
        let items = favorites.map { PackageListItem(name: $0.packageName) }
        snapshot = DashboardSnapshot(
            myPackages: snapshot.myPackages,
            favorites: items,
            statisticsSummary: snapshot.statisticsSummary,
            snapshotFreshness: snapshot.snapshotFreshness,
            lastUpdatedAt: snapshot.lastUpdatedAt,
        )
    }
}
