//
//  RequestEncoder.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public protocol RequestEncoder {
    func encode<T: Encodable>(_ value: T) throws -> Data
}
