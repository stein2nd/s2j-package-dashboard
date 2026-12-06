@testable import PackageDashboardCore
import Testing

/// `vendor/package` 形式はパースできる。
@Test func `package name accepts valid full name`() {
    let name = PackageName(fullName: "stein2nd/docs-linter")
    #expect(name?.fullName == "stein2nd/docs-linter")
}

/// 空文字・区切り不正は拒否する。
@Test func `package name rejects invalid full name`() {
    #expect(PackageName(fullName: "") == nil)
    #expect(PackageName(fullName: "vendor-only") == nil)
    #expect(PackageName(fullName: "/package") == nil)
}

/// 空ストアでは初回起動フラグが立つ。
@Test func `load dashboard use case returns first launch when empty`() async throws {
    let store = InMemoryLocalDataStore()
    let useCase = LoadDashboardUseCase(store: store, connectivity: AlwaysOnlineConnectivityMonitor())
    let result = try await useCase.execute()
    #expect(result.isFirstLaunch)
    #expect(result.snapshot.myPackages.isEmpty)
}
