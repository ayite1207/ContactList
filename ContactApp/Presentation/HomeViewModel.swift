//
//  HomeViewModel.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 28/07/2025.
//

import Foundation


class HomeViewModel {
    @Published var contacts: [Contact] = []
    @Published var isLoading: Bool = false
    @Published var isLoadingMore: Bool = false
    @Published var errorMessage: String? = nil
    
    let fetchContactsUseCase: FetchContactsUseCase
    
    init(fetchContactsUseCase: FetchContactsUseCase) {
        self.fetchContactsUseCase = fetchContactsUseCase
    }
    
    @MainActor
    func fetchData() {
        guard !isLoading && !isLoadingMore else { return }
        
        if contacts.isEmpty {
            isLoading = true
        } else {
            isLoadingMore = true
        }
        
        errorMessage = nil
        
        Task {
            do {
                let contacts = try await fetchContactsUseCase.invoke()
                print(contacts)
                
                self.contacts += contacts.results
                self.isLoading = false
                self.isLoadingMore = false
            } catch {
                print("Error fetching contacts: \(error)")
                self.errorMessage = "Failed to load contacts"
                self.isLoading = false
                self.isLoadingMore = false
            }
        }
        
    }
}
