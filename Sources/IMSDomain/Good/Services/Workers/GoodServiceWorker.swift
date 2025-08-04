//
//  GoodServiceWorker.swift
//  server
//
//  Created by Mario Rúa on 16/07/25.
//
import Vapor

enum GoodServiceWorkerError: Error {
    case invalidCSV
    case wrongValue(String)
}

public struct GoodServiceWorker: GoodServiceWorkerProtocol {
    public init() {}
    
    public func getGoods(from csvContent: String, on req: Vapor.Request) async throws -> [Good] {
        let rows = csvContent.components(separatedBy: .newlines)
            .filter { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
        
        guard !rows.isEmpty else {
            throw GoodServiceWorkerError.invalidCSV
        }
        
        let result = rows.map { row in
            return parseCSVRow(row)
        }
        
        return try getGoodDTOs(from: result)
    }
}

extension GoodServiceWorker {
    private func parseCSVRow(_ row: String) -> [String] {
        var columns: [String] = []
        var currentColumn = ""
        var insideQuotes = false
        var i = row.startIndex
        
        while i < row.endIndex {
            let char = row[i]
            
            if char == "\"" {
                insideQuotes.toggle()
            } else if char == "," && !insideQuotes {
                columns.append(currentColumn.trimmingCharacters(in: .whitespacesAndNewlines))
                currentColumn = ""
            } else {
                currentColumn.append(char)
            }
            
            i = row.index(after: i)
        }
        
        columns.append(currentColumn.trimmingCharacters(in: .whitespacesAndNewlines))
        
        return columns
    }
    
    private func validateDouble(_ value: String, title: String) throws -> Double {
        guard let doubleValue = Double(value) else {
            throw GoodServiceWorkerError.wrongValue("\(title) must be a number")
        }
        
        return doubleValue
    }
    
    private func getMeasurementUnitDTO(from row: [String]) throws -> MeasurementUnit {
        let factor = try validateDouble(row[4], title: "Factor")
        let measurementType = MeasurementType(id: nil, name: row[5])
        
        return .init(id: nil, name: row[3], abbreviation: row[2], factor: factor, measurementType: measurementType)
    }
    
    private func getProviderDTO(name: String, nit: String?, email: String?, phone: String?, address: String?) -> Provider {
        return .init(id: nil, createdAt: nil, updatedAt: nil, name: name, nit: nit, email: email, address: address, phone: phone)
    }
    
    private func getGoodDTOs(from csvRows: [[String]]) throws -> [Good] {
        guard csvRows.count > 1 else {
            throw GoodServiceWorkerError.invalidCSV
        }
        
        let headers = csvRows[0]
        let dataRows = Array(csvRows.dropFirst())
        
        return try dataRows.compactMap { row in
            guard row.count >= headers.count else {
                throw GoodServiceWorkerError.invalidCSV
            }
            
            let name = row[0]
            let description = row[1]
            
            let measurementUnit: MeasurementUnit = try getMeasurementUnitDTO(from: row)
            
            let price = try validateDouble(row[6], title: "Price")
            let quantity = try validateDouble(row[7], title: "Cuantity")
            
            let category: FoodTypeCategory = FoodTypeCategory(id: nil,
                                            name: row[8])
            
            var providers: [Provider] = []
            
            if !row[9].isEmpty {
                providers.append(getProviderDTO(name: row[9],
                                             nit: row[10],
                                             email: row[11],
                                             phone: row[12],
                                             address: row[13]))
            }
            
            if !row[14].isEmpty {
                providers.append(getProviderDTO(name: row[14],
                                            nit: row[15],
                                            email: row[16],
                                            phone: row[17],
                                            address: row[18]))
            }
            
            if !row[19].isEmpty {
                providers.append(getProviderDTO(name: row[19],
                                            nit: row[20],
                                            email: row[21],
                                            phone: row[22],
                                            address: row[23]))
            }
            
            return .init(id: nil,
                         createdAt: nil,
                         updatedAt: nil,
                         name: name,
                         description: description,
                         unit: measurementUnit,
                         price: price,
                         quantity: quantity,
                         category: category,
                         providers: providers)
        }
    }
}
