//
//  ViewControllerFactoryImpl.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 31/07/2025.
//

protocol ViewControllerFactoryProtocol {
    var useCaseFactory: UseCaseFactoryProtocol { get }
    func makeHomeViewController(coordinator: MainCoordinator) -> HomeViewController
    func makeHomeViewModel() -> HomeViewModel
    func makeContactViewController(contact: Contact, coordinator: MainCoordinator) -> ContactViewController
}

struct ViewControllerFactoryImpl: ViewControllerFactoryProtocol {
    var useCaseFactory: UseCaseFactoryProtocol
    
    func makeHomeViewController(coordinator: MainCoordinator) -> HomeViewController {
        let homeViewModel: HomeViewModel = makeHomeViewModel()
        let vc: HomeViewController = HomeViewController(viewModel: homeViewModel, navigator: coordinator)
        return vc
    }
    
    func makeHomeViewModel() -> HomeViewModel {
        let fetchContactsUseCase = useCaseFactory.makeFetchContactsUseCase()
        let HomeViewModel: HomeViewModel = HomeViewModel(fetchContactsUseCase: fetchContactsUseCase)
        return HomeViewModel
    }
    
    
    func makeContactViewController(contact: Contact, coordinator: MainCoordinator) -> ContactViewController {
        let vc: ContactViewController = ContactViewController()
        vc.contact = contact
        vc.coordinator = coordinator
        return vc
    }
}
