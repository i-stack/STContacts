import Testing
@testable import STContacts

@Suite struct STContactsPermissionTests {

    @MainActor
    @Test func requiredKeys() {
        let permission = STContactsPermission()
        #expect(permission.requiredInfoPlistKeys == ["NSContactsUsageDescription"])
    }

    @Test func statusMapping() {
        #expect(STContactsPermission.map(.notDetermined) == .notDetermined)
        #expect(STContactsPermission.map(.authorized) == .authorized)
        #expect(STContactsPermission.map(.limited) == .limited)
        #expect(STContactsPermission.map(.denied) == .denied)
        #expect(STContactsPermission.map(.restricted) == .restricted)
    }
}
