//
//  GetGoods.swift
//  IMSDomain
//
//  Created by Mario Rúa on 5/08/25.
//
import Vapor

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
