//
//  JSONResponseDecoder.swift
//  APIClient
//
//  Created by Vlad on 03.12.2026.
//

import Foundation

public struct JSONResponseDecoder: ResponseDecoder {
    private let decoder: JSONDecoder
    
    public init(decoder: JSONDecoder = JSONDecoder()) {
        self.decoder = decoder
    }
    
    public func decode<T>(_ type: T.Type, from data: Data) throws -> T where T : Decodable {
        try decoder.decode(type, from: data)
    }
}
