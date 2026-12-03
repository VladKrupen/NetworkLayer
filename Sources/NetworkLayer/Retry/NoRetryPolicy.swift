//
//  NoRetryPolicy.swift
//  APIClient
//
//  Created by Vlad on 03.12.2026.
//

import Foundation

public struct NoRetryPolicy: RetryPolicy {
    public init () {}
    
    public func shouldRetry(request: URLRequest, error: any Error, attempt: Int) -> Bool {
        return false
    }
}
