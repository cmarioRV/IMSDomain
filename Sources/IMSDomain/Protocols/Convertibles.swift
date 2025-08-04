//
//  Convertibles.swift
//  server
//
//  Created by Mario Rúa on 27/07/25.
//
import Vapor

public typealias DomainModel = Codable & Sendable

protocol DomainModelConvertible {
    associatedtype DModel: DomainModel
    func toDomainModel() -> DModel
}

