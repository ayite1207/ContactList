//
//  MainCoordinator.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 31/07/2025.
//

import UIKit

class MainCoordinator {
    var viewControllerFactoryFactory: ViewControllerFactoryProtocol
    let navigationController: UINavigationController = UINavigationController()
    let window: UIWindow
    
    init(viewControllerFactory: ViewControllerFactoryProtocol, window: UIWindow) {
        self.viewControllerFactoryFactory = viewControllerFactory
        self.window = window
    }
    
    func start() {
        let viewController = viewControllerFactoryFactory.makeHomeViewController(coordinator: self)
        navigationController.setViewControllers([viewController], animated: false)
        
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
    
    func openDetailContact(contact: Contact) {
        let contactVC = viewControllerFactoryFactory.makeContactViewController(contact: contact, coordinator: self)
        navigationController.pushViewController(contactVC, animated: true)
    }
    
    func back() {
        navigationController.popViewController(animated: true)
    }
}
