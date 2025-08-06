//
//  InvoiceService.swift
//  server
//
//  Created by Mario Rúa on 10/07/25.
//
import Vapor
import IMSDomain

struct InvoiceService: InvoiceServiceProtocol {
    let repository: any InvoiceRepositoryProtocol
    
    func getInvoiceItems(from base64Image: String, client: any Client) async throws -> [InvoiceGood] {
        let ocrText = try await repository.getOCRText(from: base64Image, client: client)
        return try await repository.getInvoiceItems(from: ocrText, client: client)
    }
    
    func getPairedItems(_ invoiceItems: [InvoiceGood], _ storedItems: [Good], client: any Client) async throws -> [PairedGood] {
        let items = try await repository.getSimilarGoods(between: invoiceItems, and: storedItems, client: client)
        return items.products
    }
}
