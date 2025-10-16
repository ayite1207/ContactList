//
//  APIClient.swift
//  ContactApp
//
//  Created by } FOLLY on 29/07/2025.
//

import Foundation

enum APIError: Error, Equatable {
    case invalidURL
    case noData
    case decodingError
    case serverError(Int)
}

protocol APIClient {
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}

class URLSessionAPIClient: APIClient {
    private let session: URLSessionProtocol
    
    init(session: URLSessionProtocol = URLSession.shared) {
        self.session = session
    }
    
    func request<T: Decodable>(_ endpoint: any Endpoint) async throws -> T {
        guard let url = endpoint.url else {
            throw APIError.invalidURL
        }
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.allHTTPHeaderFields = endpoint.headers
        
        do {
            let (data, response) = try await session.data(for: request)
            
            guard response is HTTPURLResponse else {
                throw APIError.serverError(0)
            }
            
            do {
                let decoder = JSONDecoder()
                return try decoder.decode(T.self, from: data)
            } catch {
                throw APIError.decodingError
            }
        } catch {
            throw APIError.noData
        }
    }
}
