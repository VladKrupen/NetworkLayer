//
//  NetworkLogFormatter.swift
//  APIClient
//
//  Created by Vlad on 03.12.2026.
//

import Foundation

public struct NetworkLogFormatter: NetworkLogFormatting {
    public init() {}
    
    public func format(_ event: NetworkLogEvent) -> String {
        switch event {
        case .request(let request):
            formatRequest(request)
        case .response(let request, let statusCode, let duration):
            formatResponse(request, statusCode: statusCode, duration: duration)
        case .failure(let request, let error, let duration):
            formatFailure(request, error: error, duration: duration)
        case .retry(let request, let attempt, let delay):
            formatRetry(request, attempt: attempt, delay: delay)
        }
    }
}

extension NetworkLogFormatter {
    private func formatRequest(_ request: URLRequest) -> String {
        return makeBox(
            title: "REQUEST",
            content: [
                "Method: \(request.httpMethod ?? "UNKNOWN")",
                "URL: \(request.url?.absoluteString ?? "UNKNOWN")"
            ]
        )
    }
    
    private func formatResponse(_ request: URLRequest, statusCode: Int, duration: TimeInterval) -> String {
        return makeBox(
            title: "RESPONSE",
            content: [
                "Method: \(request.httpMethod ?? "UNKNOWN")",
                "URL: \(request.url?.absoluteString ?? "UNKNOWN")",
                "Status: \(statusCode)",
                "Duration: \(formatDuration(duration))",
                "Result: SUCCESS"
            ]
        )
    }
    
    private func formatFailure(_ request: URLRequest, error: Error, duration: TimeInterval) -> String {
        return makeBox(
            title: "FAILURE",
            content: [
                "Method: \(request.httpMethod ?? "UNKNOWN")",
                "URL: \(request.url?.absoluteString ?? "UNKNOWN")",
                "Duration: \(formatDuration(duration))",
                "Error: \(error.localizedDescription)"
            ]
        )
    }
    
    private func formatRetry(_ request: URLRequest, attempt: Int, delay: TimeInterval) -> String {
        return makeBox(
            title: "RETRY",
            content: [
                "Method: \(request.httpMethod ?? "UNKNOWN")",
                "URL: \(request.url?.absoluteString ?? "UNKNOWN")",
                "Attempt: \(attempt)",
                "Delay: \(formatDuration(delay))"
            ]
        )
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        String(format: "%.0f ms", duration * 1000)
    }
    
    private func makeBox(title: String, content: [String]) -> String {
        let horizontalPadding = 1

        let maxTextWidth = max(title.count, content.map(\.count).max() ?? 0)

        let innerWidth = maxTextWidth + horizontalPadding * 2

        let top = "┌" + String(repeating: "─", count: innerWidth) + "┐"
        let separator = "├" + String(repeating: "─", count: innerWidth) + "┤"
        let bottom = "└" + String(repeating: "─", count: innerWidth) + "┘"

        func makeLine(_ text: String) -> String {
            let trailingPadding = maxTextWidth - text.count

            return "│ " + text + String(repeating: " ", count: trailingPadding) + " │"
        }

        let lines = [top, makeLine(title), separator] + content.map(makeLine) + [bottom]

        return lines.joined(separator: "\n")
    }
}
