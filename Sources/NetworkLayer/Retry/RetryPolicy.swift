//
//  RetryPolicy.swift
//  APIClient
//
//  Created by Vlad on 02.12.2026.
//

import Foundation

public protocol RetryPolicy: Sendable {
    func shouldRetry(request: URLRequest, error: Error, attempt: Int) -> Bool
    func calculateDelay(for attempt: Int) -> TimeInterval
}

public extension RetryPolicy {
    func calculateDelay(for attempt: Int) -> TimeInterval  {
        return 0
    }
}
