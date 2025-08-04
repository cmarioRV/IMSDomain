//
//  CreateGoodsUseCase.swift
//  server
//
//  Created by Mario Rúa on 16/07/25.
//

public struct GoodsUseCases: GoodUseCasesProtocol {
    let service: any GoodServiceProtocol
    
    public init(service: any GoodServiceProtocol) {
        self.service = service
    }
    
    public func createGoods(_ request: CreateGoodsRequest) async throws -> CreateGoodsResponse {
        let goods = try await service.createGoods(request.goods, on: request.req)
        return .init(goods: goods)
    }
    
    public func createGoods(_ request: CreateGoodsFromCsvRequest) async throws -> CreateGoodsFromCsvResponse {
        let goods = try await service.getGoods(from: request.csvContent, on: request.req)
        let result = try await service.createGoods(goods, on: request.req)
        return .init(goods: result)
    }
    
    public func getGoods(_ request: GetGoodsRequest) async throws -> GetGoodsResponse {
        let goods = try await service.getGoods(on: request.req)
        return .init(goods: goods)
    }
}
