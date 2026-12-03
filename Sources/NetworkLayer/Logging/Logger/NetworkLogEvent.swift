//
//  NetworkLogEvent.swift
//  APIClient
//
//  Created by Vlad on 03.12.2026.
//

import Foundation

public enum NetworkLogEvent {
    case request(URLRequest)
    case response(
        request: URLRequest,
        statusCode: Int,
        duration: TimeInterval
    )
    case failure(
        request: URLRequest,
        error: Error,
        duration: TimeInterval
    )
    case retry(
        request: URLRequest,
        attempt: Int,
        delay: TimeInterval
    )
}
