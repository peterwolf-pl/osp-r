import XCTest
@testable import SocialCore
final class CoreTests: XCTestCase {
    func testMissingMetrics() { let p = Post(platform:"TikTok",account:"A",remoteID:"1",caption:"",views:100,likes:10,comments:2); XCTAssertNil(p.engagement) }
    func testEngagement() { let p = Post(platform:"TikTok",account:"A",remoteID:"1",caption:"",views:100,likes:10,comments:2,shares:3); XCTAssertEqual(p.engagement,15) }
    func testNoZeroDenominator() { XCTAssertNil(Post(platform:"TikTok",account:"A",remoteID:"1",caption:"",views:0,likes:0,comments:0,shares:0).engagement) }
    func testSummary() { let p = Post(platform:"TikTok",account:"A",remoteID:"1",caption:"",views:100); XCTAssertTrue(Stats.summary([p]).contains("100.00")); XCTAssertTrue(Stats.summary([p]).contains("brak")) }
}
