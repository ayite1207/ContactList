//
//  ItemTableViewCell.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 30/07/2025.
//

import UIKit

protocol ItemData {
    var firstName: String { get }
    var lastName: String { get }
}

class ItemTableViewCell: UITableViewCell {
    //MARK: Properties
    var itemData: ItemData?
    
    //MARK: Components
    var containerHStack: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = 8
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    var firstName: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        return label
    }()
    
    var lastName: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 17, weight: .regular)
        return label
    }()
    
    //MARK: Init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    //MARK: Methods
    private func setUpUI(){
        contentView.addSubview(containerHStack)
        NSLayoutConstraint.activate([
            containerHStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            containerHStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerHStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            containerHStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
        
        containerHStack.addArrangedSubview(lastName)
        containerHStack.addArrangedSubview(firstName)
        
        let spacer = UIView()
        
        containerHStack.addArrangedSubview(spacer)
        NSLayoutConstraint.activate([
            containerHStack.heightAnchor.constraint(greaterThanOrEqualToConstant: 44)
        ])
    }
    
    private func setUpComponents(){
        firstName.text = itemData?.firstName
        lastName.text = itemData?.lastName
    }
    
    func configure(with itemData: ItemData) {
        self.itemData = itemData
        self.setUpComponents()
        self.setUpUI()
    }
}
