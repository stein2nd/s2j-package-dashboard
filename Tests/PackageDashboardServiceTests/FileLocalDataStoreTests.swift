import PackageDashboardCore
import PackageDashboardService
import XCTest

/// `FileLocalDataStore` のファイル I/O。
final class FileLocalDataStoreTests: XCTestCase {
    /// 未作成 JSON からは空スナップショットを読める。
    func testRoundTripEmptySnapshot() async throws {
        let directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: directory) }

        let store = FileLocalDataStore(directoryURL: directory)
        let loaded = try await store.loadDashboardSnapshot()
        XCTAssertTrue(loaded.myPackages.isEmpty)
        XCTAssertTrue(loaded.favorites.isEmpty)
    }
}
