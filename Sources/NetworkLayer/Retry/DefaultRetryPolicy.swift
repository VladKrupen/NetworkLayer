//
//  DefaultRetryPolicy.swift
//  APIClient
//
//  Created by Vlad on 03.12.2026.
//

import Foundation

public struct DefaultRetryPolicy: RetryPolicy {
    private let maxAttempt: Int
    private let initialDelay: TimeInterval
    private let multiplier: Double
    
    public init(
        maxAttempt: Int = 3,
        initialDelay: TimeInterval = 1,
        multiplier: Double = 2
    ) {
        self.maxAttempt = maxAttempt
        self.initialDelay = initialDelay
        self.multiplier = multiplier
    }
    
    public func shouldRetry(request: URLRequest, error: any Error, attempt: Int) -> Bool {
        guard attempt < maxAttempt else {
            return false
        }
        
        guard let error =  error as? NetworkError else {
            return false
        }
        
        switch error {
        case .transportError:
            return true
        case .httpError(let statusCode, _):
            return [408, 429, 500, 502, 503, 504].contains(statusCode)
        default:
            return false
        }
    }
    
    public func calculateDelay(for attempt: Int) -> TimeInterval {
        return initialDelay * pow(multiplier, Double(attempt - 1))
    }
}
