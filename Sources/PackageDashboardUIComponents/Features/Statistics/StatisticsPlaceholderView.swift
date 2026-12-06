import SwiftUI

/// 統計画面（未実装）のプレースホルダ。
struct StatisticsPlaceholderView: View {
    var body: some View {
        ContentUnavailableView {
            Label(L10n.tr("statistics.title"), systemImage: "chart.xyaxis.line")
        } description: {
            Text(L10n.tr("statistics.placeholder"))
        }
        .navigationTitle(L10n.tr("statistics.title"))
    }
}
