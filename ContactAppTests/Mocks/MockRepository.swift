//
//  MockRepository.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 02/08/2025.
//

import Foundation
@testable import ContactApp

class MockRandomUserRepository: RandomUserRepositoryProtocol {
    var mockResult: Result<Contacts, Error>?
    var fetchContactsCalled = false
    
    func fetchContacts() async throws -> Contacts {
        fetchContactsCalled = true
        
        guard let result = mockResult else {
            throw APIError.noData
        }
        
        switch result {
        case .success(let contacts):
            return contacts
        case .failure(let error):
            throw error
        }
    }
}
