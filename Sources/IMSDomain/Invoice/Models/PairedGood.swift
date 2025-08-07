//
//  PairedItem.swift
//  server
//
//  Created by Mario Rúa on 16/07/25.
//
import IMSDomain

//public struct StoredGood: DomainModel {
//    public let name: String
//    
//    public init(name: String) {
//        self.name = name
//    }
//}

public struct PairedGoods: DomainModel {
    public let products: [PairedGood]
    
    public init(products: [PairedGood]) {
        self.products = products
    }
}

public struct PairedGood: DomainModel {
    public let invoiceName: String
    public let candidateMatches: [GoodMatchResult]
    public let quantity: Double
    public let unitPrice: Double
    public let total: Double
    
    public init(invoiceName: String,
                candidateMatches: [GoodMatchResult],
                quantity: Double,
                unitPrice: Double,
                total: Double) {
        self.invoiceName = invoiceName
        self.candidateMatches = candidateMatches
        self.quantity = quantity
        self.unitPrice = unitPrice
        self.total = total
    }
}
