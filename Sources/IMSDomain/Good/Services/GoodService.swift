//
//  GoodService.swift
//  server
//
//  Created by Mario Rúa on 10/07/25.
//
import Vapor

public struct GoodService: GoodServiceProtocol {
    let repository: any GoodRepositoryProtocol
    let worker: any GoodServiceWorkerProtocol
    
    public init(repository: any GoodRepositoryProtocol, worker: any GoodServiceWorkerProtocol) {
        self.repository = repository
        self.worker = worker
    }
    
    public func createGoods(_ goods: [Good], on req: Vapor.Request) async throws -> [Good] {
        return try await repository.create(goods, with: req)
    }
    
    public func getGoods(from csvContent: String, on req: Request) async throws -> [Good] {
        return try await worker.getGoods(from: csvContent, on: req)
    }
    /*
    func getGood(id: UUID, on req: Vapor.Request) async throws -> Good {
        <#code#>
    }
    */
    
    public func getGoodByPrice(min: Double, max: Double, on req: Request) async throws -> [Good] {
        //let minPrice = try req.query.get(Double.self, at: "min")
        //let maxPrice = try req.query.get(Double.self, at: "max")
        return try await repository.getByPrice(minPrice: min, maxPrice: max, with: req)
    }
    
    public func getGoods(on req: Request) async throws -> [Good] {
        return try await repository.getAll(with: req)
    }
    /*
    func getRelatedGoods(to items: [InvoiceItem], on req: Request) async throws -> [Good] {
        []
    }
     */
}
