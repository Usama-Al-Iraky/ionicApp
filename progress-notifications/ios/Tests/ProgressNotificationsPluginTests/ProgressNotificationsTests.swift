import XCTest
@testable import ProgressNotificationsPlugin

class ProgressNotificationsTests: XCTestCase {
    func testInstantiation() {
        let implementation = ProgressNotifications()
        XCTAssertNotNil(implementation)
    }
}
