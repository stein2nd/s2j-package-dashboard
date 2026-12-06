import Foundation

/// ネットワーク到達性の抽象（オフライン表示の判定に使用）。
public protocol ConnectivityMonitoring: Sendable {
    /// 現在オンラインとみなせるか。
    func isOnline() async -> Bool
}

/// 常にオンラインとして扱うスタブ実装。
public struct AlwaysOnlineConnectivityMonitor: ConnectivityMonitoring {
    public init() {}

    public func isOnline() async -> Bool {
        true
    }
}
