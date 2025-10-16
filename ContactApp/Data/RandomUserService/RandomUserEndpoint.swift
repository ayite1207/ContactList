//
//  RandomUserEndpoint.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 29/07/2025.
//

import Foundation

enum RandomUserEndpoint: Endpoint {
    
    case fetchContacts

    var baseURL: URL {
        return URL(string: NetworkConfig.baseURL)!
    }

    var path: String {
        switch self {
        case .fetchContacts:
            return "/api/"
        }
    }

    var method: HTTPMethod {
        return .get
    }

    var headers: [String: String]? {
        return nil
    }

    var parameters: [String: String]? {
        switch self {
        case .fetchContacts:
            return ["results":"10"]
        }
    }

    var url: URL? {
        var components = URLComponents(url: baseURL.appendingPathComponent(path),
                                       resolvingAgainstBaseURL: true)
        components?.queryItems = parameters?.map { URLQueryItem(name: $0.key,
                                                                value: $0.value) }
        return components?.url
    }
}
