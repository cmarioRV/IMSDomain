//
//  Invoice.swift
//  IMSDomain
//
//  Created by Mario Rúa on 7/08/25.
//
import Vapor

public struct Invoice: DomainModel {
    let purchaseDate: String?
    let goods: [InvoiceGood]
    let provider: Provider?
    
    public init(purchaseDate: String?, goods: [InvoiceGood], provider: Provider?) {
        self.purchaseDate = purchaseDate
        self.goods = goods
        self.provider = provider
    }
}
