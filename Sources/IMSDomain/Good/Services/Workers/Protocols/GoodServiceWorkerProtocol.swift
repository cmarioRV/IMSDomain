//
//  GoodServiceWorkerProtocol.swift
//  server
//
//  Created by Mario Rúa on 16/07/25.
//
import Vapor

public protocol GoodServiceWorkerProtocol: Sendable {
    func getGoods(from csvContent: String, on req: Request) async throws -> [Good]
}
