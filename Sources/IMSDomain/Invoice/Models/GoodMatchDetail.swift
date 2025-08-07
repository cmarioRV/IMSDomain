//
//  MatchDetails.swift
//  IMSDomain
//
//  Created by Mario Rúa on 7/08/25.
//

public struct GoodMatchDetail: DomainModel {
    public let levenshteinScore: Double?
    public let tokenMatchScore: Double?
    public let phoneticScore: Double?
    public let semanticScore: Double?
    public let brandMatchScore: Double?
    public let categoryBoost: Double?
    public let explanation: String
    
    public init(
        levenshteinScore: Double? = nil,
        tokenMatchScore: Double? = nil,
        phoneticScore: Double? = nil,
        semanticScore: Double? = nil,
        brandMatchScore: Double? = nil,
        categoryBoost: Double? = nil,
        explanation: String
    ) {
        self.levenshteinScore = levenshteinScore
        self.tokenMatchScore = tokenMatchScore
        self.phoneticScore = phoneticScore
        self.semanticScore = semanticScore
        self.brandMatchScore = brandMatchScore
        self.categoryBoost = categoryBoost
        self.explanation = explanation
    }
}
