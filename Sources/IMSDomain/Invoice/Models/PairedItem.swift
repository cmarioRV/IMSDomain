//
//  PairedItem.swift
//  server
//
//  Created by Mario Rúa on 16/07/25.
//
import IMSDomain

public struct StoredGood: DomainModel {
    public let name: String
    
    public init(name: String) {
        self.name = name
    }
}

public struct PairedGoods: DomainModel {
    let products: [PairedGood]
}

public struct PairedGood: DomainModel {
    public let invoiceName: String
    public let possibleRelatedStoredGoods: [StoredGood]
    public let quantity: Double
    public let unitPrice: Double
    public let total: Double
    public let providers: [Provider]
    
    public init(invoiceName: String,
                possibleRelatedStoredGoods: [StoredGood],
                quantity: Double,
                unitPrice: Double,
                total: Double,
                providers: [Provider]) {
        self.invoiceName = invoiceName
        self.possibleRelatedStoredGoods = possibleRelatedStoredGoods
        self.quantity = quantity
        self.unitPrice = unitPrice
        self.total = total
        self.providers = providers
    }
}
