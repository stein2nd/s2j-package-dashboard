import SwiftUI

/// パッケージ一覧（未実装）のプレースホルダ画面。
struct PackagesPlaceholderView: View {
    var body: some View {
        ContentUnavailableView {
            Label(L10n.tr("packages.title"), systemImage: "shippingbox")
        } description: {
            Text(L10n.tr("packages.placeholder"))
        }
        .navigationTitle(L10n.tr("packages.title"))
    }
}
