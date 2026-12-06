import Foundation

/// 設定画面から About（S2J About Window）へ渡す表示内容。
public struct AboutConfiguration: Sendable {
    /// About 本文（Markdown）。
    public let markdown: String
    /// アプリバンドル内 LICENSE のファイル名。
    public let licenseResourceName: String
    /// アプリバンドル内謝辞 Markdown のファイル名。
    public let acknowledgementsResourceName: String
    /// 外部リンクの表示ラベル。
    public let primaryLinkTitle: String
    /// 外部リンク URL。
    public let primaryLinkURL: URL

    public init(
        markdown: String,
        licenseResourceName: String,
        acknowledgementsResourceName: String,
        primaryLinkTitle: String,
        primaryLinkURL: URL,
    ) {
        self.markdown = markdown
        self.licenseResourceName = licenseResourceName
        self.acknowledgementsResourceName = acknowledgementsResourceName
        self.primaryLinkTitle = primaryLinkTitle
        self.primaryLinkURL = primaryLinkURL
    }
}
