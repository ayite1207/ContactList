//
//  DIContainer.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 31/07/2025.
//

import UIKit

class DIContainer {
    
    let window: UIWindow
    
    // MARK: - apiClient
    lazy var apiClient: APIClient  = {
        return URLSessionAPIClient()
    }()
    
    // MARK: - CacheManager
    lazy var cacheManager: CacheManager = {
        return CacheManager()
    }()
    
    // MARK: - Repositories
    lazy var repository: RandomUserRepositoryProtocol = {
        return RandomUserRepositoryImpl(apiClient: apiClient,
                                        cacheManager: cacheManager)
    }()
    
    // MARK: - Factories
    lazy var useCaseFactory: UseCaseFactoryProtocol = {
        return UseCaseFactoryImpl(repository: repository)
    }()
    
    lazy var viewControllerFactory: ViewControllerFactoryProtocol = {
        ViewControllerFactoryImpl(useCaseFactory: useCaseFactory)
    }()
    
    // MARK: - Coordinator
    lazy var mainCoordinator: MainCoordinator = {
        MainCoordinator(viewControllerFactory: viewControllerFactory, window: window)
    }()
    
    init(window: UIWindow) {
        self.window = window
    }
}
