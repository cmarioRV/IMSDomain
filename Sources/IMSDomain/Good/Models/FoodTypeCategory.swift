//
//  Category.swift
//  server
//
//  Created by Mario Rúa on 18/07/25.
//
import Foundation
import Vapor

public struct FoodTypeCategory: DomainModel {
    public var id: UUID?
    public var name: String
    
    public init(id: UUID? = nil, name: String) {
        self.id = id
        self.name = name
    }
}
