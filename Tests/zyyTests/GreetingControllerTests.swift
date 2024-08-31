//
//  GreetingControllerTests.swift
//
//
//  Created by Fang Ling on 2024/8/31.
//

import XCTVapor
@testable import zyy

final class GreetingControllerTests: XCTestCase {
  func testGreetingController() async throws {
    let app = try await Application.make(.testing)
    try await Main.configure(app)

    try await app.test(.GET, "greeting") { response async throws in
      XCTAssertEqual(response.status, .ok)
      XCTAssertTrue(
        response.body.string.contains("Hello, World!") &&
        response.body.string.contains("Peer Address") &&
        response.body.string.contains("Time Interval Since 1970")
      )
    }
    
    try await app.asyncShutdown()
  }
}
