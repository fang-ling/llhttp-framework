//
//  GreetingController.swift
//
//
//  Created by Fang Ling on 2024/8/31.
//

import HTMLKitVapor
import Vapor

/*
 * +--------+-------------------------------------------------+----------------+
 * | Method |        Routes                                   | Authentication |
 * +--------+-------------------------------------------------+----------------+
 * | GET    | greeting                                        | None           |
 * +--------+-------------------------------------------------+----------------+
 */

struct GreetingController: RouteCollection {
  func boot(routes: RoutesBuilder) throws {
    routes.group("greeting") { route in
      route.get("", use: greetingHandler)
    }
  }
  
  func greetingHandler(request: Request) async throws -> View {
    var peerAddress: String
    if let _peerAddress = request.peerAddress {
      peerAddress = "\(_peerAddress)"
    } else {
      peerAddress = "N/A"
    }
    
    let viewModel = GreetingViewModel(
      peerAddress: peerAddress,
      timeIntervalSince1970: Date().timeIntervalSince1970
    )
    
    return try await request.htmlkit.render(GreetingView(viewModel: viewModel))
  }
}
