//
//  ConsoleNetworkLogger.swift
//  APIClient
//
//  Created by Vlad on 03.12.2026.
//

import Foundation

public struct ConsoleNetworkLogger: NetworkLogger {
    private let formatter: NetworkLogFormatting
    
    public init(formatter: NetworkLogFormatting = NetworkLogFormatter()) {
        self.formatter = formatter
    }
    
    public func log(_ event: NetworkLogEvent) {
        print(formatter.format(event))
    }
}
