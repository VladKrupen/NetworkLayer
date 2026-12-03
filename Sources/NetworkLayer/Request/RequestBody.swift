//
//  RequestBody.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public struct RequestBody {
    private let encodeClosure: (RequestEncoder) throws -> Data

    private init(
        encode: @escaping (RequestEncoder) throws -> Data
    ) {
        self.encodeClosure = encode
    }
    
    public static func encodable<T: Encodable>(_ value: T) -> Self {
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
