//
//  NetworkLogFormatting.swift
//  APIClient
//
//  Created by Vlad on 03.12.2026.
//

import Foundation

public protocol NetworkLogFormatting: Sendable {
    func format(_ event: NetworkLogEvent) -> String
}
