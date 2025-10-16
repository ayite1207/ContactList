//
//  URL+Utils.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 02/08/2025.
//

import Foundation
import UIKit

extension URL {
    func toImage() async -> UIImage? {
        do {
            let (data, _) = try await URLSession.shared.data(from: self)
            return UIImage(data: data)
        } catch {
            print("Erreur chargement image: \(error)")
            return nil
        }
    }
}
