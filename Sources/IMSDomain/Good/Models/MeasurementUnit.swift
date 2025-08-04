//
//  MeasurementUnit.swift
//  server
//
//  Created by Mario Rúa on 18/07/25.
//
import Foundation

public struct MeasurementUnit: DomainModel {
    public var id: UUID?
    public let name: String
    public let abbreviation: String
    public let factor: Double
    public var measurementType: MeasurementType
    
    public init(id: UUID? = nil,
                name: String,
                abbreviation: String,
                factor: Double,
                measurementType: MeasurementType) {
        self.id = id
        self.name = name
        self.abbreviation = abbreviation
        self.factor = factor
        self.measurementType = measurementType
    }
}
