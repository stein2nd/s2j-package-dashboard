import PackageDashboardCore
import SwiftUI

/// UC-01 ダッシュボードの SwiftUI 表示。
struct DashboardView: View {
    @Bindable var model: DashboardViewModel

    var body: some View {
        Group {
            switch model.phase {
            case .loading:
                ProgressView(L10n.tr("dashboard.loading"))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            case let .failed(failure):
                ContentUnavailableView {
                    Label(L10n.tr("dashboard.error.title"), systemImage: "exclamationmark.triangle")
                } description: {
                    Text(failureMessage(failure))
                } actions: {
                    Button(L10n.tr("dashboard.error.retry")) {
                        Task { await model.refresh() }
                    }
                }
            case let .loaded(result):
                dashboardContent(result)
            }
        }
        .navigationTitle(L10n.tr("dashboard.title"))
        .task {
            if case .loading = model.phase {
                await model.load()
            }
        }
        .refreshable {
            await model.refresh()
        }
    }

    private func dashboardContent(_ result: DashboardLoadResult) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                if result.isOffline {
                    Label(L10n.tr("dashboard.offline"), systemImage: "wifi.slash")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal)
                }

                if result.isFirstLaunch {
                    ContentUnavailableView {
                        Label(L10n.tr("dashboard.welcome.title"), systemImage: "tray")
                    } description: {
                        Text(L10n.tr("dashboard.welcome.message"))
                    }
                    .frame(maxWidth: .infinity)
                }

                packageSection(
                    title: L10n.tr("dashboard.myPackages.title"),
                    emptyMessage: L10n.tr("dashboard.myPackages.empty"),
                    items: result.snapshot.myPackages,
                )

                packageSection(
                    title: L10n.tr("dashboard.favorites.title"),
                    emptyMessage: L10n.tr("dashboard.favorites.empty"),
                    items: result.snapshot.favorites,
                )

                statisticsSection(result.snapshot.statisticsSummary)

                snapshotStatusSection(result.snapshot)
            }
            .padding(.vertical)
        }
    }

    private func packageSection(
        title: String,
        emptyMessage: String,
        items: [PackageListItem],
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .padding(.horizontal)

            if items.isEmpty {
                Text(emptyMessage)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
            } else {
                LazyVStack(spacing: 0) {
                    ForEach(items) { item in
                        PackageRowView(item: item)
                        Divider()
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    private func statisticsSection(_ summary: StatisticsSummary?) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(L10n.tr("dashboard.statistics.title"))
                .font(.headline)
                .padding(.horizontal)

            if let summary {
                VStack(alignment: .leading, spacing: 4) {
                    Text(summary.headline)
                    if let detail = summary.detail {
                        Text(detail)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.horizontal)
            } else {
                Text(L10n.tr("dashboard.statistics.empty"))
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
            }
        }
    }

    private func snapshotStatusSection(_ snapshot: DashboardSnapshot) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(L10n.tr("dashboard.snapshot.title"))
                .font(.headline)
                .padding(.horizontal)
            Text(freshnessLabel(snapshot.snapshotFreshness))
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.horizontal)
            if let updated = snapshot.lastUpdatedAt {
                Text(L10n.tr("dashboard.snapshot.lastUpdated", updated.formatted(date: .abbreviated, time: .shortened)))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
            }
        }
    }

    private func freshnessLabel(_ freshness: SnapshotFreshness) -> String {
        switch freshness {
        case .fresh: L10n.tr("dashboard.snapshot.fresh")
        case .stale: L10n.tr("dashboard.snapshot.stale")
        case .unknown: L10n.tr("dashboard.snapshot.unknown")
        }
    }

    private func failureMessage(_ failure: DashboardFailure) -> String {
        switch failure {
        case .storageUnavailable:
            L10n.tr("dashboard.failure.storageUnavailable")
        case let .underlyingMessage(message):
            message
        }
    }
}

private struct PackageRowView: View {
    let item: PackageListItem

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "shippingbox")
                .foregroundStyle(.tint)
            VStack(alignment: .leading, spacing: 4) {
                Text(item.name.fullName)
                    .font(.body.weight(.medium))
                if let summary = item.summary, !summary.isEmpty {
                    Text(summary)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.vertical, 8)
        .accessibilityElement(children: .combine)
    }
}
