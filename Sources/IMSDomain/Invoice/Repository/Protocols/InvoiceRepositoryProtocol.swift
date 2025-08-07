//
//  InvoiceRepositoryProtocol.swift
//  server
//
//  Created by Mario Rúa on 16/07/25.
//
import Vapor
import IMSDomain

public protocol InvoiceRepositoryProtocol: Sendable {
    func getOCRText(from base64Image: String, client: any Client) async throws -> String
    func getInvoiceItems(from text: String, client: any Client) async throws -> [InvoiceGood]
    func getSimilarGoods(between invoiceItems: [InvoiceGood], and goods: [Good], client: any Client) async throws -> PairedGoods
    func getSimilarGoods(between invoiceItems: [InvoiceGood], and goods: [Good]) async throws -> PairedGoods
}
