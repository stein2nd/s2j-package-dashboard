import S2JAboutWindow
import SwiftUI

/// 設定スクリーン（Packagist 認証・About・バージョン表示）。
public struct SettingsView: View {
    private let about: AboutConfiguration?

    public init(about: AboutConfiguration? = nil) {
        self.about = about
    }

    public var body: some View {
        List {
            Section {
                NavigationLink {
                    PackagistCredentialPlaceholderView()
                } label: {
                    Label(L10n.tr("settings.packagist.title"), systemImage: "key")
                }
            } footer: {
                Text(L10n.tr("settings.packagist.footer"))
            }

            if let about {
                Section(L10n.tr("settings.app.section")) {
                    NavigationLink {
                        AboutView(
                            content: about.markdown,
                            licenseResourceName: about.licenseResourceName,
                            acknowledgementsResourceName: about.acknowledgementsResourceName,
                            resourceBundle: .main,
                        )
                        .navigationTitle(L10n.tr("settings.about"))
                        .navigationBarTitleDisplayMode(.inline)
                    } label: {
                        Label(L10n.tr("settings.about"), systemImage: "info.circle")
                    }
                    Link(about.primaryLinkTitle, destination: about.primaryLinkURL)
                    LabeledContent(L10n.tr("settings.version"), value: bundleShortVersion)
                }
            } else {
                Section(L10n.tr("settings.app.section")) {
                    LabeledContent(L10n.tr("settings.version"), value: bundleShortVersion)
                }
            }
        }
        .navigationTitle(L10n.tr("settings.title"))
    }

    private var bundleShortVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "—"
    }
}

private struct PackagistCredentialPlaceholderView: View {
    var body: some View {
        ContentUnavailableView {
            Label(L10n.tr("settings.packagist.title"), systemImage: "key")
        } description: {
            Text(L10n.tr("settings.packagist.placeholder"))
        }
        .navigationTitle(L10n.tr("settings.packagist.title"))
        .navigationBarTitleDisplayMode(.inline)
    }
}
