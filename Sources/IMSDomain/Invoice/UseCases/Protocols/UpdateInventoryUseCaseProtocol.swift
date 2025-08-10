//
//  UpdateInventoryUseCaseProtocol.swift
//  server
//
//  Created by Mario Rúa on 16/07/25.
//

public protocol UpdateInventoryUseCaseProtocol: Sendable {
    func stockingGoods(request: UpdateInventoryRequest) async throws -> UpdateInventoryResponse
    func parsingItems(request: ParsingItemsRequest) async throws -> UpdateInventoryResponse
}
