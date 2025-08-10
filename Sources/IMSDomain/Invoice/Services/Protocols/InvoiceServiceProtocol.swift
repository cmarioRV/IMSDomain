//
//  InvoiceServiceProtocol.swift
//  server
//
//  Created by Mario Rúa on 10/07/25.
//
import Vapor
import IMSDomain

public protocol InvoiceServiceProtocol: Sendable {
    func getInvoice(from ocrText: String, client: any Client) async throws -> Invoice
    func getInvoiceItems(from base64Image: String, client: any Client) async throws -> Invoice
    func getPairedItems(_ invoiceItems: [InvoiceGood], _ storedItems: [Good], client: any Client) async throws -> [PairedGood]
    func getPairedItems(_ invoiceItems: [InvoiceGood], _ storedItems: [Good]) async throws -> [PairedGood]
}
