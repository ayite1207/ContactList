//
//  ContactHeaderView.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 02/08/2025.
//

import UIKit

protocol ContactHeaderData: AnyObject {
    var imageURL: URL { get }
    var contactHeaderName: String { get }
    var contactHeaderLocation: String { get }
}

class ContactHeaderView: UIView {
    
    //MARK: Properties
    var data: ContactHeaderData?
    
    private var backAction: (() -> Void)?
    
    //MARK: Components
    var containerVStack: UIStackView = {
        var stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 16
        return stackView
    }()
    
    var backButton: UIButton = {
        var button = UIButton()
        button.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        button.tintColor = .white
        button.backgroundColor = UIColor(white: 1.0, alpha: 0.2)
        button.layer.cornerRadius = 12
        return button
    }()
    
    var contactImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.borderColor = UIColor.white.cgColor
        imageView.layer.borderWidth = 2
        imageView.backgroundColor = .systemGray5
        
        return imageView
    }()
    
    var nameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        return label
    }()
    
    var contactLocation: UILabel  = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = UIColor(white: 1.0, alpha: 0.8)
        label.textAlignment = .center
        return label
    }()
    
    //MARK: Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.setUpComponents()
        self.configureUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        self.setUpComponents()
        self.configureUI()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        contactImageView.layoutIfNeeded()
        contactImageView.layer.cornerRadius = contactImageView.frame.width / 2
        
        if let gradientLayer = layer.sublayers?.first as? CAGradientLayer {
            gradientLayer.frame = bounds
        }
    }
    
    //MARK: Methods
    func configure(with data: ContactHeaderData, action: @escaping (() -> Void)) {
        self.data = data
        self.backAction = action
        self.setUpComponents()
        self.setupButtonAction()
        self.setupGradient()
    }
    
    private func configureUI() {
        addSubview(containerVStack)
        addSubview(backButton)
        
        containerVStack.translatesAutoresizingMaskIntoConstraints = false
        backButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 16),
            backButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 24),
            backButton.heightAnchor.constraint(equalToConstant: 24)
        ])
        
        NSLayoutConstraint.activate([
            containerVStack.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 60),
            containerVStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            containerVStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            containerVStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -20)
        ])
        
        containerVStack.addArrangedSubview(contactImageView)
        NSLayoutConstraint.activate([
            contactImageView.widthAnchor.constraint(equalToConstant: 100),
            contactImageView.heightAnchor.constraint(equalToConstant: 100)
        ])
        
        containerVStack.addArrangedSubview(nameLabel)
        
        containerVStack.addArrangedSubview(contactLocation)
        NSLayoutConstraint.activate([
            contactLocation.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -40)
        ])
    }
    
    private func setupGradient() {
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            UIColor.systemBlue.cgColor,
            UIColor.systemPurple.cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        gradientLayer.frame = bounds
        
        layer.insertSublayer(gradientLayer, at: 0)
    }
    
    private func setupButtonAction() {
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
    }
    
    private func setUpComponents(){
        if let url = data?.imageURL {
            loadImage(from: url)
        }
        
        nameLabel.text = data?.contactHeaderName
        contactLocation.text = data?.contactHeaderLocation
    }
    
    private func loadImage(from url: URL) {
        Task {
            if let image = await url.toImage() {
                DispatchQueue.main.async {
                    self.contactImageView.image = image
                }
            }
        }
    }
    
    @objc private func backButtonTapped() {
        backAction?()
    }
}
