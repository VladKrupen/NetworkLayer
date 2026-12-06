//
//  NetworkError.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public enum NetworkError: Error {
    case invalidURL
    case transportError(underlying: Error)
    case invalidResponse
    case httpError(statusCode: Int, data: Data?)
    case encodingError(underlying: Error)
    case decodingError(underlying: Error)
}

extension NetworkError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .invalidURL: "Invalid URL"
        case .transportError(let error): "Transport error - \(error.localizedDescription)"
        case .invalidResponse: "Invalid response"
        case .httpError(let statusCode, _): "HTTP error - \(statusCode)"
        case .encodingError(let error): "Encoding error - \(error.localizedDescription)"
        case .decodingError(let error): "Decoding error - \(error.localizedDescription)"
        }
    }
}
