//
//  Mapper.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 29/07/2025.
//

protocol Mapper {
    associatedtype T
    associatedtype U

    static func convert(entity: T) -> U
}
