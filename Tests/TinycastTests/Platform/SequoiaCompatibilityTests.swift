import Foundation
import Testing

@testable import Tinycast

struct SequoiaCompatibilityTests {
    @Test func cloudSyncIsUnavailableAndHasNoSettingsRoute() {
        #expect(!CloudSyncAvailability.isEntitled)
        #expect(!SettingsTab.allCases.contains(.iCloudSync))
        #expect(SettingsTab(slug: "icloud-sync") == nil)
        #expect(!SettingsSearchCatalog.entries.contains { $0.tab == .iCloudSync })
    }

    @Test func compatibilityIdentityNeverUsesUpstreamUpdates() {
        for identifier in ["org.sequoiacast.test", "org.sequoiacast.test.dev"] {
            let channel = ReleaseChannel(bundleID: identifier)
            #expect(!channel.updatesItself)
            #expect(!channel.accepts(prerelease: false))
            #expect(!channel.accepts(prerelease: true))
        }
    }
}
