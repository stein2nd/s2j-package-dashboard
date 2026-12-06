import Foundation
import PackageDashboardUIComponents

/// About に渡す文言・バンドル内リソース名・外部リンクをまとめる。
enum PackageDashboardAbout {
    /// アプリバンドル内ライセンス全文のリソース名。
    static let licenseResourceName = "LICENSE.txt"
    /// アプリバンドル内謝辞 Markdown のリソース名。
    static let acknowledgementsResourceName = "ACKNOWLEDGEMENTS.md"
    /// プロジェクトの GitHub URL。
    static let primaryLinkURL = URL(string: "https://github.com/stein2nd/s2j-package-dashboard")!

    /// About フッター等に表示する外部リンクのラベル（ローカライズ済み）。
    static var primaryLinkTitle: String {
        L10n.tr("about.primaryLinkTitle")
    }

    /// About 本文 Markdown（ローカライズ済み）。
    static var markdown: String {
        L10n.tr("about.markdown")
    }
}
