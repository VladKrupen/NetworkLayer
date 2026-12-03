//
//  HTTPHeaders.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public struct HTTPHeaders: Sendable {
    private var storage: [String: String]
    public var all: [String: String] {
        storage
    }
    
    public init(storage: [String : String] = .init()) {
        self.storage = storage
    }
    
    public mutating func set(name: String, value: String) {
        storage[name] = value
    }
}
