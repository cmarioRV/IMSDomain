//
//  GoodRepositoryProtocol.swift
//  server
//
//  Created by Mario Rúa on 16/07/25.
//
import Vapor

public protocol GoodRepositoryProtocol: Sendable {
    func create(_ goods: [Good], with req: Request) async throws -> [Good]
    func getAll(with req: Request) async throws -> [Good]
    func getByPrice(minPrice: Double, maxPrice: Double, with req: Request) async throws -> [Good]
    func delete(_ good: Good, with req: Request) async throws -> Bool
}
