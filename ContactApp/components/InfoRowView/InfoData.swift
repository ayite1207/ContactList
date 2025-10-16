//
//  InfoData.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 03/08/2025.
//

import UIKit

protocol InfoRowData {
    var leftIcon: UIImage? { get }
    var title: String? { get }
    var subtitle: String? { get }
    var rightIcon: UIImage? { get }
    var action: (() -> Void)? { get }
}

struct InfoData: InfoRowData {
    let leftIcon: UIImage?
    let title: String?
    let subtitle: String?
    let rightIcon: UIImage?
    let action: (() -> Void)?
    
    init(leftIcon: UIImage? = nil,
         title: String? = nil,
         subtitle: String? = nil,
         rightIcon: UIImage? = nil,
         action: (() -> Void)? = nil) {
        self.leftIcon = leftIcon
        self.title = title
        self.subtitle = subtitle
        self.rightIcon = rightIcon
        self.action = action
    }
}
