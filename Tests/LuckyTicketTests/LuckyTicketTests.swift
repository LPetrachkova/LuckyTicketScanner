import Testing
@testable import LuckyTicket

@Test("Check unlucky ticket ", arguments: [
    "1234",
    "myticket",
    "12346"
])
func testUnluckyTicket(ticket: String) {
    #expect(!checkLuckyTicket(ticket: ticket))
}

@Test("Check lucky ticket ", arguments: [
        "12344321",
        "553193",
        "3416"
    ])
func testLuckyTicket(ticket: String) {
    #expect(checkLuckyTicket(ticket: ticket))
}















//import XCTest
//@testable import LuckyTicket
//
//final class TicketTests: XCTestCase {
//
//    func testHappyTickets() {
//        XCTAssertTrue(checkLuckyTicket(ticket: "123321"))
//        XCTAssertTrue(checkLuckyTicket(ticket: "1111"))
//        XCTAssertTrue(checkLuckyTicket(ticket: "1234554321"))
//
//    }
//
//    func testUnhappyTickets() {
//        XCTAssertFalse(checkLuckyTicket(ticket: "123456"))
//        XCTAssertFalse(checkLuckyTicket(ticket: "12a4"))
//        XCTAssertFalse(checkLuckyTicket(ticket: "12345"))
//        XCTAssertFalse(checkLuckyTicket(ticket: "myhappyticket"))
//    }
//}
