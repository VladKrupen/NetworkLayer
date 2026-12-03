//
//  HTTPTransport.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public protocol HTTPTransport {
    func execute(_ request: URLRequest) async throws -> (Data, URLResponse)
}
