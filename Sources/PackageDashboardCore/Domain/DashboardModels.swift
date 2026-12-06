import Foundation

/// スナップショットの鮮度（キャッシュとリモートの一致度の抽象）。
public enum SnapshotFreshness: String, Sendable, Codable {
    case fresh
    case stale
    case unknown
}

/// ダッシュボードに載せる統計の一行要約。
public struct StatisticsSummary: Hashable, Sendable, Codable {
    /// 一覧上の見出し行。
    public let headline: String
    /// 補足説明（任意）。
    public let detail: String?

    public init(headline: String, detail: String? = nil) {
        self.headline = headline
        self.detail = detail
    }
}

/// ダッシュボードに表示する永続データのスナップショット。
public struct DashboardSnapshot: Hashable, Sendable, Codable {
    public let myPackages: [PackageListItem]
    public let favorites: [PackageListItem]
    public let statisticsSummary: StatisticsSummary?
    /// キャッシュ鮮度メタデータ。
    public let snapshotFreshness: SnapshotFreshness
    /// 最後にローカルへ書き込んだ日時。
    public let lastUpdatedAt: Date?

    public init(
        myPackages: [PackageListItem],
        favorites: [PackageListItem],
        statisticsSummary: StatisticsSummary?,
        snapshotFreshness: SnapshotFreshness,
        lastUpdatedAt: Date?,
    ) {
        self.myPackages = myPackages
        self.favorites = favorites
        self.statisticsSummary = statisticsSummary
        self.snapshotFreshness = snapshotFreshness
        self.lastUpdatedAt = lastUpdatedAt
    }

    /// 未初期化・空データの既定スナップショット。
    public static let empty = DashboardSnapshot(
        myPackages: [],
        favorites: [],
        statisticsSummary: nil,
        snapshotFreshness: .unknown,
        lastUpdatedAt: nil,
    )
}

/// ダッシュボード読み込み時の失敗区分。
public enum DashboardFailure: Error, Equatable, Sendable {
    case storageUnavailable
    case underlyingMessage(String)
}
