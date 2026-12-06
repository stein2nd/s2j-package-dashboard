import Foundation

/// サイドバーで選択するアプリ内セクション。
public enum AppSection: String, CaseIterable, Identifiable, Sendable {
    case dashboard
    case packages
    case statistics
    case settings

    public var id: String {
        rawValue
    }

    /// ローカライズ済みのサイドバー表示名。
    public var title: String {
        switch self {
        case .dashboard: L10n.tr("section.dashboard")
        case .packages: L10n.tr("section.packages")
        case .statistics: L10n.tr("section.statistics")
        case .settings: L10n.tr("section.settings")
        }
    }

    /// SF Symbol 名。
    public var systemImage: String {
        switch self {
        case .dashboard: "square.grid.2x2"
        case .packages: "shippingbox"
        case .statistics: "chart.xyaxis.line"
        case .settings: "gearshape"
        }
    }
}
