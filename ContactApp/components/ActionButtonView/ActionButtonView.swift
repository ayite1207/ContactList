//
//  ActionButtonView.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 02/08/2025.
//

import UIKit

class ActionButtonView: UIView {
    
    // MARK: - Properties
    private var data: ActionButtonData?
    
    // MARK: - UI Components
    private lazy var containerVStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .center
        stack.distribution = .fill
        stack.layer.cornerRadius = 12
        stack.layer.borderColor = UIColor.systemGray6.cgColor
        stack.layer.borderWidth = 2
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private lazy var iconContainerView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 15
        return view
    }()
    
    private lazy var iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .label
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .medium)
        label.textColor = .label
        label.textAlignment = .center
        label.numberOfLines = 1
        return label
    }()
    
    // MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    // MARK: - Setup
    private func setupUI() {
        guard let data = data else { return }
        backgroundColor = .white
        layer.cornerRadius = 12
        
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 100)
        ])
        
        addSubview(containerVStack)
        
        NSLayoutConstraint.activate([
            containerVStack.topAnchor.constraint(equalTo: topAnchor),
            containerVStack.leadingAnchor.constraint(equalTo: leadingAnchor),
            containerVStack.trailingAnchor.constraint(equalTo: trailingAnchor),
            containerVStack.bottomAnchor.constraint(equalTo: bottomAnchor),
        ])
        
        containerVStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        iconContainerView.subviews.forEach { $0.removeFromSuperview() }
        
        if let icon = data.icon {
            iconContainerView.addSubview(iconImageView)
            iconImageView.image = icon
            
            if let iconTintColor = data.iconTintColor {
                iconImageView.tintColor = iconTintColor
            }
            
            if let bgColor = data.backgroundColor {
                iconContainerView.backgroundColor = bgColor
            }
            
            containerVStack.addArrangedSubview(iconContainerView)
            
            NSLayoutConstraint.activate([
                iconContainerView.topAnchor.constraint(equalTo: containerVStack.topAnchor, constant: 15)
            ])
            
            NSLayoutConstraint.activate([
                iconContainerView.widthAnchor.constraint(equalToConstant: 30),
                iconContainerView.heightAnchor.constraint(equalToConstant: 30),
                
                iconImageView.centerXAnchor.constraint(equalTo: iconContainerView.centerXAnchor),
                iconImageView.centerYAnchor.constraint(equalTo: iconContainerView.centerYAnchor),
                iconImageView.widthAnchor.constraint(equalToConstant: 15),
                iconImageView.heightAnchor.constraint(equalToConstant: 15)
            ])
        }
        
        if let title = data.title {
            titleLabel.text = title
            containerVStack.addArrangedSubview(titleLabel)
        }
        
        isUserInteractionEnabled = data.action != nil
//        alpha = data.action != nil ? 1.0 : 0.6
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(buttonTapped))
        addGestureRecognizer(tapGesture)
        isUserInteractionEnabled = true
    }
    
    // MARK: - Configuration
    func configure(with data: ActionButtonData) {
        self.data = data
        setupUI()
    }
    
    // MARK: - Actions
    @objc private func buttonTapped() {
        UIView.animate(withDuration: 0.1, animations: {
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.transform = CGAffineTransform.identity
            }
        }
        
        data?.action?()
    }
}
