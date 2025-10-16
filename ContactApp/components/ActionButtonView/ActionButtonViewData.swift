//
//  ActionButtonViewData.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 03/08/2025.
//

import UIKit

protocol ActionButtonData {
    var icon: UIImage? { get }
    var title: String? { get }
    var backgroundColor: UIColor? { get }
    var iconTintColor: UIColor? { get }
    var action: (() -> Void)? { get }
}

struct ActionButtonViewData: ActionButtonData {
    let icon: UIImage?
    let title: String?
    let backgroundColor: UIColor?
    let iconTintColor: UIColor?
    let action: (() -> Void)?
    
    init(icon: UIImage? = nil,
         title: String? = nil,
         backgroundColor: UIColor? = .systemGray6,
         iconTintColor: UIColor? = .label,
         action: (() -> Void)? = nil) {
        self.icon = icon
        self.title = title
        self.backgroundColor = backgroundColor
        self.iconTintColor = iconTintColor
        self.action = action
    }
}
