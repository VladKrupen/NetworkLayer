//
//  JSONRequestEncoder.swift
//  APIClient
//
//  Created by Vlad on 03.12.2026.
//

import Foundation

public struct JSONRequestEncoder: RequestEncoder {
    private let encoder: JSONEncoder
    
    public init(encoder: JSONEncoder = JSONEncoder()) {
        self.encoder = encoder
    }
    
    public func encode<T>(_ value: T) throws -> Data where T : Encodable {
        try encoder.encode(value)
    }
}
