//
//  InvoiceGood.swift
//  IMSRepository
//
//  Created by Mario Rúa on 5/08/25.
//
import Vapor

public struct InvoiceGood: DomainModel {
    public var name: String
    public var quantity: Double
    public var unit: String
    public var unitPrice: Double
    public var total: Double
}
