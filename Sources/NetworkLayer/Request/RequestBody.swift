//
//  RequestBody.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public struct RequestBody: Sendable {
    private let encodeClosure: @Sendable (RequestEncoder) throws -> Data

    private init(
        encode: @Sendable @escaping (RequestEncoder) throws -> Data
    ) {
        self.encodeClosure = encode
    }
    
    public static func encodable<T: Encodable & Sendable>(_ value: T) -> Self {
        Self { encoder in
            try encoder.encode(value)
        }
    }

    public static func data(_ data: Data) -> Self {
        Self { _ in
            data
        }
    }

    public func encode(using encoder: RequestEncoder) throws -> Data {
        try encodeClosure(encoder)
    }
}
