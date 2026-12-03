//
//  NetworkConfiguration.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public struct NetworkConfiguration: Sendable {
    public let baseURL: URL
    public let timeoutInterval: TimeInterval
    
    public init(
        baseURL: URL,
        timeoutInterval: TimeInterval = 30
    ) {
        self.baseURL = baseURL
        self.timeoutInterval = timeoutInterval
    }
}
