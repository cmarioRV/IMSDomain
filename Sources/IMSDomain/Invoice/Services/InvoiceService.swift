//
//  InvoiceService.swift
//  server
//
//  Created by Mario Rúa on 10/07/25.
//
import Vapor
import IMSDomain

public struct InvoiceService: InvoiceServiceProtocol {
    let repository: any InvoiceRepositoryProtocol
    
    public init(repository: any InvoiceRepositoryProtocol) {
        self.repository = repository
    }
    
    public func getInvoiceItems(from base64Image: String, client: any Client) async throws -> Invoice {
        let ocrText = try await repository.getOCRText(from: base64Image, client: client)
        return try await repository.getInvoiceItems(from: ocrText, client: client)
    }
    
    public func getPairedItems(_ invoiceItems: [InvoiceGood], _ storedItems: [Good], client: any Client) async throws -> [PairedGood] {
        let items = try await repository.getSimilarGoods(between: invoiceItems, and: storedItems, client: client)
        return items.products
    }
    
    public func getPairedItems(_ invoiceItems: [InvoiceGood], _ storedItems: [Good]) async throws -> [PairedGood] {
            let items = try await repository.getSimilarGoods(between: invoiceItems, and: storedItems)
            return items.products
    }
    
    public func getInvoice(from ocrText: String, client: any Client) async throws -> Invoice {
        return try await repository.getInvoiceItems(from: ocrText, client: client)
    }
}
