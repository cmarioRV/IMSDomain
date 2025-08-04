//
//  MeasurementType.swift
//  server
//
//  Created by Mario Rúa on 19/07/25.
//
import Foundation

public struct MeasurementType: DomainModel {
    public let id: UUID?
    public let name: String
    
    public init(id: UUID? = nil, name: String) {
        self.id = id
        self.name = name
    }
}
