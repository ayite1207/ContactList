//
//  NetWorkConfig.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 29/07/2025.
//

import Foundation

enum NetworkConfig {
    static let baseURL = "https://randomuser.me"
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
}

protocol Endpoint {
    var baseURL: URL { get }
    var path: String { get }
    var method: HTTPMethod { get }
    var headers: [String: String]? { get }
    var parameters: [String: String]? { get }
    var url: URL? { get }
}
