import Foundation
import Network
import PackageDashboardCore

/// `NWPathMonitor` による到達性監視。
public final class SystemConnectivityMonitor: ConnectivityMonitoring, @unchecked Sendable {
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "com.s2j.package-dashboard.connectivity")
    private var online = true

    public init() {
        monitor.pathUpdateHandler = { [weak self] path in
            self?.online = path.status == .satisfied
        }
        monitor.start(queue: queue)
    }

    deinit {
        monitor.cancel()
    }

    public func isOnline() async -> Bool {
        online
    }
}
