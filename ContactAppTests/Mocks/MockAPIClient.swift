//
//  MockAPIClient.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 02/08/2025.
//

import Foundation
@testable import ContactApp

class MockAPIClient: APIClient {
    var mockResult: Result<Any, Error>?
    var requestCalled = false
    
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        requestCalled = true
        
        guard let result = mockResult else {
            throw APIError.noData
        }
        
        switch result {
        case .success(let data):
            guard let typedData = data as? T else {
                throw APIError.decodingError
            }
            return typedData
        case .failure(let error):
            throw error
        }
    }
}
