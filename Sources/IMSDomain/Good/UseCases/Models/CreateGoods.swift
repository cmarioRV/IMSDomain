//
//  CreateGoodsFromCSV.swift
//  server
//
//  Created by Mario Rúa on 16/07/25.
//

import Vapor

public struct CreateGoodsRequest {
    let goods: [Good]
    let req: Request
    
    public init(goods: [Good], req: Request) {
        self.goods = goods
        self.req = req
    }
}

public struct CreateGoodsResponse {
    public let goods: [Good]
    
    public init(goods: [Good]) {
        self.goods = goods
    }
}

public struct CreateGoodsFromCsvRequest {
    let csvContent: String
    let req: Request
    
    public init(csvContent: String, req: Request) {
        self.csvContent = csvContent
        self.req = req
    }
}

public struct CreateGoodsFromCsvResponse {
    public let goods: [Good]
    
    public init(goods: [Good]) {
        self.goods = goods
    }
}

public struct GetGoodsRequest {
    let req: Request
    
    public init(req: Request) {
        self.req = req
    }
}

public struct GetGoodsResponse {
    public let goods: [Good]
    
    public init(goods: [Good]) {
        self.goods = goods
    }
}
