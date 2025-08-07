//
//  GoodMatchResult.swift
//  server
//
//  Created by Mario Rúa on 7/08/25.
//

public struct GoodMatchResult: DomainModel {
    public let candidateGood: Good
    public let score: Double
    public let confidence: MatchConfidence
    public let matchStrategy: MatchStrategy
    public let details: GoodMatchDetail
    
    public init(candidateGood: Good, score: Double, confidence: MatchConfidence, strategy: MatchStrategy, details: GoodMatchDetail) {
        self.candidateGood = candidateGood
        self.score = score
        self.confidence = confidence
        self.matchStrategy = strategy
        self.details = details
    }
}
