//
//  Request.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public struct Request<T: Decodable>: Sendable {
    public let path: String
    public let method: HTTPMethod
    public let headers: HTTPHeaders
    public let queryParameters: [String: String]
    public let body: RequestBody?
    
    public init(
        path: String,
        method: HTTPMethod,
        headers: HTTPHeaders = HTTPHeaders(),
        queryParameters: [String : String] = .init(),
        body: RequestBody? = nil,
    ) {
        self.path = path
        self.method = method
        self.headers = headers
        self.queryParameters = queryParameters
        self.body = body
    }
}
