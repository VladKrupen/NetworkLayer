//
//  NoNetworkLogger.swift
//  APIClient
//
//  Created by Vlad on 03.12.2026.
//

import Foundation

public struct NoNetworkLogger: NetworkLogger {
    public init() {}
    
    public func log(_ event: NetworkLogEvent) {}
}
