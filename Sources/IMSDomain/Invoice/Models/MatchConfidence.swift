//
//  MatchConfidence.swift
//  IMSDomain
//
//  Created by Mario Rúa on 7/08/25.
//


public enum MatchConfidence: String, CaseIterable, DomainModel {
    case none = "none"      
    case high = "high"      // > 0.85
    case medium = "medium"  // 0.70 - 0.85
    case low = "low"        // 0.50 - 0.70
    case veryLow = "very_low" // < 0.50
}
