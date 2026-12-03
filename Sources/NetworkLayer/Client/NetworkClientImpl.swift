//
//  NetworkClientImpl.swift
//  APIClient
//
//  Created by Vlad on 30.11.2026.
//

import Foundation

public struct NetworkClientImpl: NetworkClient {
    private let configuration: NetworkConfiguration
    private let transport: HTTPTransport
    private let requestEncoder: RequestEncoder
    private let responseDecoder: ResponseDecoder
    private let retryPolicy: RetryPolicy
    private let logger: NetworkLogger
    
    public init(
        configuration: NetworkConfiguration,
        transport: HTTPTransport,
        requestEncoder: RequestEncoder,
        responseDecoder: ResponseDecoder,
        retryPolicy: RetryPolicy = NoRetryPolicy(),
        logger: NetworkLogger = NoNetworkLogger()
    ) {
        self.configuration = configuration
        self.transport = transport
        self.requestEncoder = requestEncoder
        self.responseDecoder = responseDecoder
        self.retryPolicy = retryPolicy
        self.logger = logger
    }
    
    public func send<T>(_ request: Request<T>) async throws -> NetworkResponse<T> where T : Decodable {
        let urlRequest = try makeURLRequest(from: request)
        let startTime = ContinuousClock.now
        logger.log(.request(urlRequest))
        
        do {
            let (data, httpResponse) = try await performWithRetry(urlRequest)
            let value = try decode(T.self, data: data)
            
            let duration = startTime.duration(to: .now)

            logger.log(
                .response(
                    request: urlRequest,
                    statusCode: httpResponse.statusCode,
                    duration: duration.timeInterval
                )
            )
            
            return NetworkResponse(
                value: value,
                statusCode: httpResponse.statusCode,
                headers: httpResponse.allHeaderFields
            )
        } catch {
            let duration = startTime.duration(to: .now)
            
            logger.log(
                .failure(
                    request: urlRequest,
                    error: error,
                    duration: duration.timeInterval
                )
            )
            
            throw error
        }
    }
}

// MARK: Request Execution
extension NetworkClientImpl {
    private func performWithRetry(_ urlRequest: URLRequest) async throws -> (Data, HTTPURLResponse) {
        var attempt = 1
        
        while true {
            do {
                return try await performRequest(urlRequest)
            } catch {
                guard retryPolicy.shouldRetry(
                    request: urlRequest,
                    error: error,
                    attempt: attempt
                ) else {
                    throw error
                }
                
                let delay = retryPolicy.calculateDelay(for: attempt)
                
                logger.log(
                    .retry(
                        request: urlRequest,
                        attempt: attempt,
                        delay: delay
                    )
                )
                
                if delay > 0 {
                    try await Task.sleep(for: .seconds(delay))
                }
                
                attempt += 1
            }
        }
    }
    
    private func performRequest(_ urlRequest: URLRequest) async throws -> (Data, HTTPURLResponse) {
        let (data, response): (Data, URLResponse)
        
        do {
            (data, response) = try await transport.execute(urlRequest)
        } catch is CancellationError {
            throw CancellationError()
        } catch let error as URLError where error.code == .cancelled {
            throw CancellationError()
        } catch {
            throw NetworkError.transportError(underlying: error)
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw NetworkError.httpError(
                statusCode: httpResponse.statusCode,
                data: data.isEmpty ? nil : data
            )
        }
        
        return (data, httpResponse)
    }
    
    private func decode<T: Decodable>(_ type: T.Type, data: Data) throws -> T {
        if T.self == EmptyResponse.self {
            guard let response = EmptyResponse() as? T else {
                throw NetworkError.invalidResponse
            }
            
            return response
        }
        
        do {
            return try responseDecoder.decode(type, from: data)
        } catch {
            throw NetworkError.decodingError(underlying: error)
        }
    }
}

// MARK: URLRequest
extension NetworkClientImpl {
    private func makeURLRequest<T: Decodable>(from request: Request<T>) throws -> URLRequest {
        let url = configuration.baseURL.appending(path: request.path)
        
        var components: URLComponents? = URLComponents(
            url: url,
            resolvingAgainstBaseURL: false
        )
        
        if !request.queryParameters.isEmpty {
            components?.queryItems = request.queryParameters.map {
                URLQueryItem(
                    name: $0.key,
                    value: $0.value
                )
            }
        }
        
        guard let url = components?.url else {
            throw NetworkError.invalidURL
        }
        
        var urlRequest = URLRequest(
            url: url,
            timeoutInterval: configuration.timeoutInterval
        )
        
        urlRequest.httpMethod = request.method.rawValue
        
        for (name, value) in request.headers.all {
            urlRequest.setValue(
                value,
                forHTTPHeaderField: name
            )
        }
        
        if let body = request.body {
            do {
                urlRequest.httpBody = try body.encode(using: requestEncoder)
            } catch {
                throw NetworkError.encodingError(underlying: error)
            }
        }
        
        return urlRequest
    }
}
