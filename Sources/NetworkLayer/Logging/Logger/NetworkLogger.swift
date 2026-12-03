//
//  NetworkLogger.swift
//  APIClient
//
//  Created by Vlad on 03.12.2026.
//

import Foundation

public protocol NetworkLogger: Sendable {
    func log(_ event: NetworkLogEvent)
}
