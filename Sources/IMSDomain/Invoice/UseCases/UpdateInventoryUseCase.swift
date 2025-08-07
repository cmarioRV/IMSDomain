//
//  GetGoodsFromInvoiceUseCase.swift
//  server
//
//  Created by Mario Rúa on 11/07/25.
//
import IMSDomain

public struct UpdateInventoryUseCase: UpdateInventoryUseCaseProtocol {
    let goodService: any GoodServiceProtocol
    let invoiceService: any InvoiceServiceProtocol
    
    public init(goodService: any GoodServiceProtocol, invoiceService: any InvoiceServiceProtocol) {
        self.goodService = goodService
        self.invoiceService = invoiceService
    }
    
    public func stockingGoods(request: UpdateInventoryRequest) async throws -> UpdateInventoryResponse {
        let invoiceItems = try await invoiceService.getInvoiceItems(from: request.base64Image, client: request.req.client)
        let storedGoods = try await goodService.getGoods(on: request.req)
//        let pairedItems = try await invoiceService.getPairedItems(invoiceItems, storedGoods, client: request.req.client)
        let pairedItems = try await invoiceService.getPairedItems(invoiceItems, storedGoods)
        return .init(products: pairedItems)
    }
}
