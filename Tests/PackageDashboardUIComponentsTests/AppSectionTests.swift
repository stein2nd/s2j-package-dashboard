import PackageDashboardUIComponents
import Testing

/// ダッシュボードのタイトルは `section.dashboard` キーと一致する。
@Test func `app section dashboard title uses localization key`() {
    #expect(AppSection.dashboard.title == L10n.tr("section.dashboard"))
}

/// サイドバーは 4 セクション固定。
@Test func `app section all cases count`() {
    #expect(AppSection.allCases.count == 4)
}
