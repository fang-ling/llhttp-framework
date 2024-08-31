//
//  zyy.swift
//
//
//  Created by Fang Ling on 2024/8/31.
//

import Vapor

@main
struct Main {
  static let VERSION = "1.0.0-alpha.1"
  static let APPLICATION_NAME = "zyy"
  
  static func main() async throws {
    var env = try Environment.detect()
    try LoggingSystem.bootstrap(from: &env)
    
    let app = try await Application.make(.detect())

    do {
      try await configure(app)
    } catch {
      app.logger.report(error: error)
      try? await app.asyncShutdown()
      throw error
    }

    app.logger.notice("\(APPLICATION_NAME) v\(VERSION)")
    
    try await app.execute()
    try await app.asyncShutdown()
  }

  /* App configuration */
  static func configure(_ app: Application) async throws {
    app.middleware.use(FileMiddleware(publicDirectory: "Public"))
    
    try registerRoutes(app)
  }
  
  /* App routes */
  private static func registerRoutes(_ app: Application) throws {
    try app.register(collection: GreetingController())
  }
}
