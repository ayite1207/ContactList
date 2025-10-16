//
//  Contacts.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 29/07/2025.
//

import Foundation

// MARK: - Contacts
struct Contacts: Codable {
    let results: [Contact]
    let info: Info
}

// MARK: - Info
struct Info: Codable {
    let seed: String
    let results, page: Int
    let version: String
}

// MARK: - Contact
class Contact: Codable {
    let gender: Gender
    let name: Name
    let location: Location
    let email: String
    let login: Login
    let dob: Dob
    let registered: Dob
    let phone: String
    let cell: String
    let id: ID
    let picture: Picture
    let nat: String
    
    init(gender: Gender, name: Name, location: Location, email: String, login: Login, dob: Dob, registered: Dob, phone: String, cell: String, id: ID, picture: Picture, nat: String) {
        self.gender = gender
        self.name = name
        self.location = location
        self.email = email
        self.login = login
        self.dob = dob
        self.registered = registered
        self.phone = phone
        self.cell = cell
        self.id = id
        self.picture = picture
        self.nat = nat
    }
}

extension Contact: ItemData {
    var firstName: String {
        self.name.first
    }
    
    var lastName: String {
        self.name.last
    }
    
    
}

extension Contact: ContactHeaderData {
    var contactHeaderName: String {
        self.name.first + " " + self.name.last
        
    }
    
    var contactHeaderLocation: String {
        self.location.city + ", " + self.location.state
    }
    
    var imageURL: URL {
        self.picture.large
    }
}

// MARK: - Dob
struct Dob: Codable{
    let date: Date
    let age: Int
}

enum Gender: String, Codable {
    case female = "female"
    case male = "male"
}

// MARK: - ID
struct ID: Codable {
    let name: String
    let value: String?
}

// MARK: - Location
struct Location: Codable {
    let street: Street
    let city, state, country: String
    let coordinates: Coordinates
    let timezone: Timezone
}

// MARK: - Coordinates
struct Coordinates: Codable {
    let latitude, longitude: Double
}

// MARK: - Street
struct Street: Codable {
    let number: Int
    let name: String
}

// MARK: - Timezone
struct Timezone: Codable {
    let offset, description: String
}

// MARK: - Login
struct Login: Codable {
    let uuid, username, password, salt: String
    let md5, sha1, sha256: String
}

// MARK: - Name
struct Name: Codable {
    let title: String
    let first: String
    let last: String
}

// MARK: - Picture
struct Picture: Codable {
    let large, medium, thumbnail: URL
}
