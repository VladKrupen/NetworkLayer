//
//  NetworkResponse.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public struct NetworkResponse<Value> {
    public let value: Value
    public let statusCode: Int
    public let headers: [AnyHashable: Any]
    
    public init(
        value: Value,
        statusCode: Int,
        headers: [AnyHashable : Any]
    ) {
        self.value = value
        self.statusCode = statusCode
        self.headers = headers
    }
}
