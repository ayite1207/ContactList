//
//  ContactViewController.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 31/07/2025.
//

import UIKit

class ContactViewController: UIViewController {
    
    //MARK: Properties
    var contact: Contact?
    var coordinator: MainCoordinator?
    
    var contactHeaderView: ContactHeaderView = ContactHeaderView()
    
    let phoneRow = InfoRowView()
    let emailRow = InfoRowView()
    let addressRow = InfoRowView()
    
    let callButton = ActionButtonView()
    let messageButton = ActionButtonView()
    let emailButton = ActionButtonView()
    
    //MARK: Components
    var scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.alwaysBounceVertical = true
        return scrollView
    }()
    
    var containerVstack: UIStackView = {
        let vstack = UIStackView()
        vstack.axis = .vertical
        vstack.spacing = 8
        vstack.alignment = .center
        return vstack
    }()
    
    var  buttonsHStack: UIStackView = {
        let hstack = UIStackView()
        hstack.axis = .horizontal
        hstack.distribution = .fillEqually
        hstack.spacing = 16
        return hstack
    }()
    
    var infoVstack: UIStackView = {
        let vstack = UIStackView()
        vstack.axis = .vertical
        vstack.spacing = 8
        vstack.alignment = .leading
        return vstack
    }()
    
    let infoRowTitle: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .bold)
        label.textColor = .label
        label.textAlignment = .left
        label.text = "Contact Information"
        return label
    }()
    
    //MARK: Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureComponents()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    //MARK: Methods
    private func configureComponents() {
        guard let contact = contact else { return }
        let phoneData = InfoData(
            leftIcon: UIImage(systemName: "phone.fill"),
            title: "Phone",
            subtitle: contact.phone,
            action: { [weak self] in
                guard let self = self else { return }
            }
        )
        phoneRow.configure(with: phoneData)
        
        let emailData = InfoData(
            leftIcon: UIImage(systemName: "envelope.fill"),
            title: "Email",
            subtitle: contact.email
        )
        emailRow.configure(with: emailData)
        
        let addressData = InfoData(
            leftIcon: UIImage(systemName: "location.fill"),
            title: "Address",
            subtitle: "\(contact.location.city), \(contact.location.state)"
        )
        addressRow.configure(with: addressData)
        
        let callData = ActionButtonViewData(
            icon: UIImage(systemName: "phone.fill"),
            title: "Call",
            backgroundColor: .systemGreen.withAlphaComponent(0.2),
            iconTintColor: .systemGreen
        )
        callButton.configure(with: callData)
        
        let messageData = ActionButtonViewData(
            icon: UIImage(systemName: "message.fill"),
            title: "Message",
            backgroundColor: .systemBlue.withAlphaComponent(0.2),
            iconTintColor: .systemBlue
        )
        messageButton.configure(with: messageData)
        
        let emailActionData = ActionButtonViewData(
            icon: UIImage(systemName: "envelope.fill"),
            title: "Email",
            backgroundColor: .systemOrange.withAlphaComponent(0.2),
            iconTintColor: .systemOrange
        )
        emailButton.configure(with: emailActionData)
        
        contactHeaderView.configure(with: contact, action: { [weak self] in
            guard let self = self else { return }
            coordinator?.back()
        })
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        
        view.addSubview(containerVstack)
        containerVstack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            containerVstack.topAnchor.constraint(equalTo: view.topAnchor),
            containerVstack.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            containerVstack.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        containerVstack.addArrangedSubview(contactHeaderView)
        contactHeaderView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            contactHeaderView.topAnchor.constraint(equalTo: containerVstack.topAnchor),
            contactHeaderView.leadingAnchor.constraint(equalTo: containerVstack.leadingAnchor),
            contactHeaderView.trailingAnchor.constraint(equalTo: containerVstack.trailingAnchor)
        ])
        
        containerVstack.addArrangedSubview(buttonsHStack)
        NSLayoutConstraint.activate([
            buttonsHStack.leadingAnchor.constraint(equalTo: containerVstack.leadingAnchor, constant: 16),
            buttonsHStack.trailingAnchor.constraint(equalTo: containerVstack.trailingAnchor, constant: -16),
            buttonsHStack.topAnchor.constraint(equalTo: contactHeaderView.bottomAnchor, constant: -16)
        ])
        
        buttonsHStack.addArrangedSubview(callButton)
        buttonsHStack.addArrangedSubview(messageButton)
        buttonsHStack.addArrangedSubview(emailButton)
        
        containerVstack.addArrangedSubview(infoVstack)
        NSLayoutConstraint.activate([
            infoVstack.leadingAnchor.constraint(equalTo: containerVstack.leadingAnchor, constant: 16),
            infoVstack.trailingAnchor.constraint(equalTo: containerVstack.trailingAnchor, constant: -16)
        ])
        
        infoVstack.addArrangedSubview(infoRowTitle)
        NSLayoutConstraint.activate([
            infoRowTitle.leadingAnchor.constraint(equalTo: infoVstack.leadingAnchor),
            infoRowTitle.trailingAnchor.constraint(equalTo: infoVstack.trailingAnchor),
            infoRowTitle.heightAnchor.constraint(equalToConstant: 40)
        ])
        
        infoVstack.addArrangedSubview(phoneRow)
        NSLayoutConstraint.activate([
            phoneRow.leadingAnchor.constraint(equalTo: infoVstack.leadingAnchor),
            phoneRow.trailingAnchor.constraint(equalTo: infoVstack.trailingAnchor)
        ])
        
        infoVstack.addArrangedSubview(emailRow)
        NSLayoutConstraint.activate([
            emailRow.leadingAnchor.constraint(equalTo: infoVstack.leadingAnchor),
            emailRow.trailingAnchor.constraint(equalTo: infoVstack.trailingAnchor)
        ])
        
        infoVstack.addArrangedSubview(addressRow)
        NSLayoutConstraint.activate([
            addressRow.leadingAnchor.constraint(equalTo: infoVstack.leadingAnchor),
            addressRow.trailingAnchor.constraint(equalTo: infoVstack.trailingAnchor)
        ])
        
    }
}
