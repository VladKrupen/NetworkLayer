//
//  RequestEncoder.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public protocol RequestEncoder: Sendable {
    func encode<T: Encodable>(_ value: T) throws -> Data
}
