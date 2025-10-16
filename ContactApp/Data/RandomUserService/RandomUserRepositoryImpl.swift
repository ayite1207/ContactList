//
//  RandomUserRepositoryImpl.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 29/07/2025.
//

class RandomUserRepositoryImpl: RandomUserRepositoryProtocol {
    private let apiClient: APIClient
    private let cacheManager: ContactsCacheProtocol
    
    init(apiClient: APIClient, cacheManager: CacheManager) {
        self.apiClient = apiClient
        self.cacheManager = cacheManager
    }
    
    func fetchContacts() async  throws -> Contacts {
        do {
            let endpoint = RandomUserEndpoint.fetchContacts
            let result: ContactsDTO = try await apiClient.request(endpoint)
            let contact = ContactsDTO.convert(entity: result)
            cacheManager.saveContacts(data: contact, cacheKey: .contacts)
            return contact
        } catch {
            guard let contacts = cacheManager.loadCached(typeData: Contacts.self, cacheKey: .contacts) else {
                print("Cache not found And Error: \(error) ")
                throw error
            }
            print("Error: \(error) BUT Cache Found ")
            return contacts as! Contacts
        }
    }
}
