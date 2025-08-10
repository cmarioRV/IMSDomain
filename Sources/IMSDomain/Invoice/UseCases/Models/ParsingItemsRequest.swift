//
//  ParsingItemsRequest.swift
//  IMSDomain
//
//  Created by Mario Rúa on 9/08/25.
//

import Vapor

public struct ParsingItemsRequest {
    let req: Request
    let ocrText: String
    
    public init(req: Request, ocrText: String) {
        self.req = req
        self.ocrText = ocrText
    }
}
