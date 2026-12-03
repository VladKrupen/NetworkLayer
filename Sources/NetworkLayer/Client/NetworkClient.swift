//
//  NetworkClient.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public protocol NetworkClient: Sendable {
    func send<T: Decodable>(_ request: Request<T>) async throws -> NetworkResponse<T>
}
