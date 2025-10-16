//
//  InfoRowView.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 02/08/2025.
//

import UIKit

class InfoRowView: UIView {
    
    // MARK: - Properties
    private var data: InfoRowData?
    
    // MARK: - Components
    private lazy var containerHStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private lazy var leftIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .systemGray
        return imageView
    }()
    
    private lazy var labelsVStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .leading
        stack.spacing = 2
        return stack
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .medium)
        label.textColor = .secondaryLabel
        return label
    }()
    
    private lazy var subtitleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .label
        return label
    }()
    
    private lazy var rightIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .systemGray2
        return imageView
    }()
    
    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    // MARK: - Methods
    private func setupUI() {
        guard let data = data else { return }
        
        backgroundColor = .white
        layer.cornerRadius = 12
        layer.borderWidth = 1
        layer.borderColor = UIColor.systemGray5.cgColor
        
        addSubview(containerHStack)
        
        NSLayoutConstraint.activate([
            containerHStack.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            containerHStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            containerHStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            containerHStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16)
        ])
        
        containerHStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        labelsVStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        if let leftIcon = data.leftIcon {
            leftIconImageView.image = leftIcon
            containerHStack.addArrangedSubview(leftIconImageView)
            
            NSLayoutConstraint.activate([
                leftIconImageView.widthAnchor.constraint(equalToConstant: 24),
                leftIconImageView.heightAnchor.constraint(equalToConstant: 24)
            ])
        }
        
        if data.title != nil || data.subtitle != nil {
            containerHStack.addArrangedSubview(labelsVStack)
            
            if let title = data.title {
                titleLabel.text = title
                labelsVStack.addArrangedSubview(titleLabel)
            }
            
            if let subtitle = data.subtitle {
                subtitleLabel.text = subtitle
                labelsVStack.addArrangedSubview(subtitleLabel)
            }
        }
        
        let spacer = UIView()
        containerHStack.addArrangedSubview(spacer)
        
        if let rightIcon = data.rightIcon {
            rightIconImageView.image = rightIcon
            containerHStack.addArrangedSubview(rightIconImageView)
            
            NSLayoutConstraint.activate([
                rightIconImageView.widthAnchor.constraint(equalToConstant: 20),
                rightIconImageView.heightAnchor.constraint(equalToConstant: 20)
            ])
        }
        
        isUserInteractionEnabled = data.action != nil
        alpha = data.action != nil ? 1.0 : 0.8
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(viewTapped))
        addGestureRecognizer(tapGesture)
        isUserInteractionEnabled = true
    }
    
    @objc private func viewTapped() {
        data?.action?()
    }
    
    func configure(with data: InfoRowData) {
        self.data = data
        setupUI()
    }
    
}
