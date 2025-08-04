//
//  CreateGoodUseCaseProtocol.swift
//  server
//
//  Created by Mario Rúa on 16/07/25.
//

public protocol GoodUseCasesProtocol: Sendable {
    func createGoods(_ request: CreateGoodsRequest) async throws -> CreateGoodsResponse
    func createGoods(_ request: CreateGoodsFromCsvRequest) async throws -> CreateGoodsFromCsvResponse
    func getGoods(_ request: GetGoodsRequest) async throws -> GetGoodsResponse
}
