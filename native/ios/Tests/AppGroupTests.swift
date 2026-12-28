import XCTest
@testable import S1Print

final class AppGroupTests: XCTestCase {
    func testDeclaredGroupWins() {
        XCTAssertEqual(Inbox.pickGroup(["group.other"]) { _ in true }, Inbox.declaredGroup)
    }
    func testRenamedGroupIsFound() {
        let renamed = "group.com.factadte.s1printer.TEAM123"
        let picked = Inbox.pickGroup(["group.aaa", renamed]) { $0 != Inbox.declaredGroup }
        XCTAssertEqual(picked, renamed)
    }
    func testReadsGroupsFromProfile() {
        var profile = Data([0x30, 0x82, 0x00])
        profile.append(Data("""
        <?xml version="1.0" encoding="UTF-8"?><plist version="1.0"><dict><key>Entitlements</key><dict>
        <key>com.apple.security.application-groups</key><array><string>group.x</string></array>
        </dict></dict></plist>
        """.utf8))
        profile.append(Data([0x00, 0xff]))
        XCTAssertEqual(Inbox.provisionedGroups(profile), ["group.x"])
    }
}
