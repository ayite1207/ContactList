//
//  RandomUserRepository.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 29/07/2025.
//

import Foundation

protocol RandomUserRepositoryProtocol {
    func fetchContacts() async throws -> Contacts
}
