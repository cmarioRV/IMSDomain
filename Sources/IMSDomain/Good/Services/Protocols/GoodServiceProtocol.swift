//
//  GoodServiceProtocol.swift
//  server
//
//  Created by Mario Rúa on 16/07/25.
//
import Vapor

public protocol GoodServiceProtocol: Sendable {
    func createGoods(_ goods: [Good], on req: Request) async throws -> [Good]
    func getGoods(from csvContent: String, on req: Request) async throws -> [Good]
    func getGoods(on req: Request) async throws -> [Good]
    func getGoodByPrice(min: Double, max: Double, on req: Request) async throws -> [Good]
    //func getRelatedGoods(to items: [InvoiceItem], on req: Request) async throws -> [Good]
    //func getGood(id: UUID, on req: Request) async throws -> Good
    //func updateGood(id: UUID, _ dto: UpdateUserDTO, on req: Request) async throws -> User
    //func deleteGood(id: UUID, _ dto: UpdateUserDTO, on req: Request) async throws -> User
}
