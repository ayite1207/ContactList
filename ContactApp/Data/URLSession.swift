//
//  URLSession.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 02/08/2025.
//

import Foundation

protocol URLSessionProtocol {
    func data(for request: URLRequest) async throws -> (Data, URLResponse)
}

extension URLSession: URLSessionProtocol {}
