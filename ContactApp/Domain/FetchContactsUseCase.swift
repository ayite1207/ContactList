//
//  FetchContactsUseCase.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 29/07/2025.
//

import Foundation

protocol FetchContactsUseCase {
    func invoke() async throws -> Contacts
}

class FetchContactsUseCaseImpl: FetchContactsUseCase {
    let repository: RandomUserRepositoryProtocol
    
    public init(repository: RandomUserRepositoryProtocol) {
        self.repository = repository
    }
    
    func invoke() async throws -> Contacts {
        try await repository.fetchContacts()
    }
}
