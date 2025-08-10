//
//  StockingGoods.swift
//  server
//
//  Created by Mario Rúa on 11/07/25.
//
import Vapor

public struct UpdateInventoryRequest {
    let req: Request
    let base64Image: String
    
    public init(req: Request, base64Image: String) {
        self.req = req
        self.base64Image = base64Image
    }
}

public struct UpdateInventoryResponse {
    public let purchaseDate: String?
    public let providerName: String?
    public let products: [PairedGood]
}
