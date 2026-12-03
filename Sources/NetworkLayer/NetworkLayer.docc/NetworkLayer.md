# ``NetworkLayer``

A lightweight, modular, and configurable networking layer built with Swift Concurrency.

## Overview

The `Networking` module provides a reusable abstraction for executing HTTP requests and handling server responses.

It is designed around protocol-oriented programming and dependency injection, allowing networking components to be configured independently and replaced with custom implementations.

The module uses Swift Concurrency for asynchronous request execution and supports configurable request encoding, response decoding, retry policies, and logging.

### Key Features

- **HTTP Methods** — supports GET, POST, PUT, PATCH, and DELETE requests.
- **Request Configuration** — provides a configurable base URL, timeout interval, headers, query parameters, and request body.
- **Serialization** — supports customizable request encoding and response decoding, with built-in JSON implementations.
- **Response Handling** — provides typed responses containing the decoded value, HTTP status code, and response headers.
- **Error Handling** — distinguishes between URL construction, transport, HTTP, encoding, and decoding errors.
- **Retry Mechanism** — supports configurable retry policies, including exponential backoff.
- **Logging** — provides configurable logging of requests, responses, failures, and retry attempts.

### Architecture

The module consists of several independent components that work together to execute an HTTP request.

The `NetworkClient` is the main entry point. It receives a `Request` describing the endpoint, HTTP method, headers, query parameters, and optional request body.

The `NetworkClientImpl` prepares the `URLRequest` using the provided configuration, encodes the request body when necessary, and delegates execution to the `HTTPTransport`.

The transport returns the response data and HTTP response. The client validates the response, handles HTTP errors, and decodes the response data using the configured `ResponseDecoder`.

Optional retry and logging components can be injected to customize request execution behavior.

### Basic Usage

Create a network client by providing the required dependencies:

```swift
let client = NetworkClientImpl(
    configuration: NetworkConfiguration(
        baseURL: URL(string: "https://api.example.com")!
    ),
    transport: URLSessionTransport(),
    requestEncoder: JSONRequestEncoder(),
    responseDecoder: JSONResponseDecoder()
)
```

Define a request:

```swift
let request = Request<User>(
    path: "users/1",
    method: .GET
)
```

Execute the request asynchronously:

```swift
let response = try await client.send(request)

let user = response.value
let statusCode = response.statusCode
let headers = response.headers
```

### Customization

The networking components can be replaced independently through their protocols.

For example, a custom transport, request encoder, response decoder, retry policy, or logger can be provided without modifying the core networking implementation.

This makes the module suitable for different applications, environments, and testing scenarios.

## Topics

### Core

- ``NetworkClient``
- ``NetworkClientImpl``
- ``NetworkConfiguration``
- ``NetworkResponse``

### Requests

- ``Request``
- ``RequestBody``
- ``HTTPMethod``
- ``HTTPHeaders``
- ``EmptyResponse``

### Transport

- ``HTTPTransport``
- ``URLSessionTransport``

### Serialization

- ``RequestEncoder``
- ``JSONRequestEncoder``
- ``ResponseDecoder``
- ``JSONResponseDecoder``

### Error Handling

- ``NetworkError``

### Retry Policies

- ``RetryPolicy``
- ``DefaultRetryPolicy``
- ``NoRetryPolicy``

### Logging

- ``NetworkLogger``
- ``ConsoleNetworkLogger``
- ``NoNetworkLogger``
- ``NetworkLogEvent``

### Logging Formatting

- ``NetworkLogFormatting``
- ``NetworkLogFormatter``
