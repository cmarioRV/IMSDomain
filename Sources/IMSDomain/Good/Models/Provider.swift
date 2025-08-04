//
//  Provider.swift
//  server
//
//  Created by Mario Rúa on 10/07/25.
//
import Foundation

public struct Provider: DomainModel {
    public var id: UUID?
    public var createdAt: Date?
    public var updatedAt: Date?
    public var name: String
    public var nit: String?
    public var email: String?
    public var address: String?
    public var phone: String?
    
    public init(id: UUID? = nil,
                createdAt: Date? = nil,
                updatedAt: Date? = nil,
                name: String,
                nit: String? = nil,
                email: String? = nil,
                address: String? = nil,
                phone: String? = nil) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.name = name
        self.nit = nit
        self.email = email
        self.address = address
        self.phone = phone
    }
}
