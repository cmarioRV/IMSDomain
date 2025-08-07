//
//  MatchStrategy.swift
//  IMSDomain
//
//  Created by Mario Rúa on 7/08/25.
//


public enum MatchStrategy: String, CaseIterable, DomainModel {
    case none = "none"
    case exact = "exact"
    case levenshtein = "levenshtein"
    case tokenBased = "token_based"
    case phonetic = "phonetic"
    case semantic = "semantic"
    case brandAware = "brand_aware"
    case categoryAware = "category_aware"
    case hybrid = "hybrid"
    case substring = "substring"
}
