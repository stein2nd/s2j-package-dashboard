import Foundation

/// `PackageDashboardUIComponents` バンドル内の `Localizable.strings` を参照する。
public enum L10n {
    private final class BundleToken: NSObject {}

    /// 文字列テーブルが入った Framework バンドル。
    public static var resourceBundle: Bundle {
        #if SWIFT_PACKAGE
            Bundle.module
        #else
            Bundle(for: BundleToken.self)
        #endif
    }

    /// キーに対応するローカライズ文字列を返す。
    public static func tr(_ key: String) -> String {
        NSLocalizedString(key, bundle: resourceBundle, comment: "")
    }

    /// `printf` 形式のローカライズ文字列を返す。
    public static func tr(_ key: String, _ arguments: CVarArg...) -> String {
        String(format: tr(key), locale: Locale.current, arguments: arguments)
    }
}
