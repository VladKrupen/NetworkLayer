//
//  URLSessionTransport.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public struct URLSessionTransport: HTTPTransport {
    private let session: URLSession
    
    public init(session: URLSession = .shared) {
        self.session = session
    }

    public func execute(_ request: URLRequest) async throws -> (Data, URLResponse) {
        try await session.data(for: request)
    }
}
