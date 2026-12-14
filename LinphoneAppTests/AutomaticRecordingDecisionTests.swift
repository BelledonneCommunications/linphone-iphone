import XCTest
@testable import LinphoneApp

final class AutomaticRecordingDecisionTests: XCTestCase {
	func testEligibleFirstMediaEventStartsOnlyOncePerCall() {
		let callData = CallAppData()
		XCTAssertTrue(callData.consumeAutomaticRecordingDecision { true })
		XCTAssertFalse(callData.consumeAutomaticRecordingDecision {
			XCTFail("Later media events must not reconsider automatic recording")
			return true
		})
		XCTAssertTrue(CallAppData().consumeAutomaticRecordingDecision { true })
	}

	func testIneligibleFirstMediaEventIsNotRetriedWhenEligibilityChanges() {
		let callData = CallAppData()
		XCTAssertFalse(callData.consumeAutomaticRecordingDecision { false })
		XCTAssertFalse(callData.consumeAutomaticRecordingDecision { true })
	}

	func testDecisionIsConsumedBeforeAReentrantMediaCallback() {
		let callData = CallAppData()
		XCTAssertTrue(callData.consumeAutomaticRecordingDecision {
			XCTAssertFalse(callData.consumeAutomaticRecordingDecision { true })
			return true
		})
	}
}
