//
//  UseCasesFactory.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 31/07/2025.
//

protocol UseCaseFactoryProtocol {
    func makeFetchContactsUseCase() -> FetchContactsUseCase
}

class UseCaseFactoryImpl: UseCaseFactoryProtocol {
    private let repository: RandomUserRepositoryProtocol
    
    init(repository: RandomUserRepositoryProtocol) {
        self.repository = repository
    }
    
    func makeFetchContactsUseCase() -> FetchContactsUseCase {
        return FetchContactsUseCaseImpl(repository: repository)
    }
}
