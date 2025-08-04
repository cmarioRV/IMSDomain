//
//  Good.swift
//  server
//
//  Created by Mario Rúa on 10/07/25.
//
import Foundation

public struct Good: DomainModel {
    public var id: UUID?
    public var createdAt: Date?
    public var updatedAt: Date?
    public var name: String
    public var description: String?
    public var unit: MeasurementUnit
    public var price: Double
    public var quantity: Double
    public var category: FoodTypeCategory
    public var providers: [Provider]
    
    public init(id: UUID? = nil,
                createdAt: Date? = nil,
                updatedAt: Date? = nil,
                name: String,
                description: String?,
                unit: MeasurementUnit,
                price: Double,
                quantity: Double,
                category: FoodTypeCategory,
                providers: [Provider]) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.name = name
        self.description = description
        self.unit = unit
        self.price = price
        self.quantity = quantity
        self.category = category
        self.providers = providers
    }
}
