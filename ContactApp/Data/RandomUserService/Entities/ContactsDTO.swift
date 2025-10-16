//
//  ContactsDTO.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 29/07/2025.
//

import Foundation

// MARK: - ContactsDTO
struct ContactsDTO: Codable {
    let results: [ContactDTO]
    let info: InfoDTO
}

// MARK: - InfoDTO
struct InfoDTO: Codable {
    let seed: String
    let results, page: Int
    let version: String
}

// MARK: - ContactDTO
struct ContactDTO: Codable {
    let gender: GenderDTO
    let name: NameDTO?
    let location: LocationDTO
    let email: String
    let login: LoginDTO
    let dob, registered: DobDTO
    let phone: String
    let cell: String
    let id: IDDTO
    let picture: PictureDTO
    let nat: String
}

// MARK: - DobDTO
struct DobDTO: Codable {
    let date: String
    let age: Int
}

enum GenderDTO: String, Codable {
    case female = "female"
    case male = "male"
}

// MARK: - IDDTO
struct IDDTO: Codable {
    let name: String
    let value: String?
}

// MARK: - Location
struct LocationDTO: Codable {
    let street: StreetDTO
    let city, state, country: String
//    let postcode: String
    let coordinates: CoordinatesDTO
    let timezone: TimezoneDTO
}

// MARK: - CoordinatesDTO
struct CoordinatesDTO: Codable {
    let latitude, longitude: String
}

//enum PostcodeDTO: Codable {
//    case integer(Int)
//    case string(String)
//
//    init(from decoder: Decoder) throws {
//        let container = try decoder.singleValueContainer()
//        if let x = try? container.decode(Int.self) {
//            self = .integer(x)
//            return
//        }
//        if let x = try? container.decode(String.self) {
//            self = .string(x)
//            return
//        }
//        throw DecodingError.typeMismatch(Postcode.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for Postcode"))
//    }
//
//    func encode(to encoder: Encoder) throws {
//        var container = encoder.singleValueContainer()
//        switch self {
//        case .integer(let x):
//            try container.encode(x)
//        case .string(let x):
//            try container.encode(x)
//        }
//    }
//}

// MARK: - StreetDTO
struct StreetDTO: Codable {
    let number: Int
    let name: String
}

// MARK: - TimezoneDTO
struct TimezoneDTO: Codable {
    let offset, description: String
}

// MARK: - LoginDTO
struct LoginDTO: Codable {
    let uuid, username, password, salt: String
    let md5, sha1, sha256: String
}

// MARK: - NameDTO
struct NameDTO: Codable {
    let title: String?
    let first: String?
    let last: String?
}

// MARK: - PictureDTO
struct PictureDTO: Codable {
    let large, medium, thumbnail: String
}


// MARK: - Mappers Implementation
extension ContactsDTO: Mapper {
    typealias T = Self
    typealias U = Contacts
    
    static func convert(entity: ContactsDTO) -> Contacts {
        return Contacts(
            results: entity.results.map { ContactDTO.convert(entity: $0) },
            info: InfoDTO.convert(entity: entity.info)
        )
    }
}

extension InfoDTO: Mapper {
    typealias T = Self
    typealias U = Info
    
    static func convert(entity: InfoDTO) -> Info {
        return Info(
            seed: entity.seed,
            results: entity.results,
            page: entity.page,
            version: entity.version
        )
    }
}

extension ContactDTO: Mapper {
    typealias T = Self
    typealias U = Contact
    
    static func convert(entity: ContactDTO) -> Contact {
        return Contact(
            gender: GenderDTO.convert(entity: entity.gender),
            name: NameDTO.convert(entity: entity.name ?? NameDTO(title: "", first: "", last: "")),
            location: LocationDTO.convert(entity: entity.location),
            email: entity.email,
            login: LoginDTO.convert(entity: entity.login),
            dob: DobDTO.convert(entity: entity.dob),
            registered: DobDTO.convert(entity: entity.registered),
            phone: entity.phone,
            cell: entity.cell,
            id: IDDTO.convert(entity: entity.id),
            picture: PictureDTO.convert(entity: entity.picture),
            nat: entity.nat
        )
    }
}

extension DobDTO: Mapper {
    typealias T = Self
    typealias U = Dob
    
    static func convert(entity: DobDTO) -> Dob {
        let formatter = ISO8601DateFormatter()
        let date = formatter.date(from: entity.date) ?? Date()
        
        return Dob(
            date: date,
            age: entity.age
        )
    }
}

extension GenderDTO: Mapper {
    typealias T = Self
    typealias U = Gender
    
    static func convert(entity: GenderDTO) -> Gender {
        switch entity {
        case .female:
            return .female
        case .male:
            return .male
        }
    }
}

extension IDDTO: Mapper {
    typealias T = Self
    typealias U = ID
    
    static func convert(entity: IDDTO) -> ID {
        return ID(
            name: entity.name,
            value: entity.value
        )
    }
}

extension LocationDTO: Mapper {
    typealias T = Self
    typealias U = Location
    
    static func convert(entity: LocationDTO) -> Location {
//        let postcodeString: String
//        switch entity.postcode {
//        case .integer(let value):
//            postcodeString = String(value)
//        case .string(let value):
//            postcodeString = value
//        }
        
        return Location(
            street: StreetDTO.convert(entity: entity.street),
            city: entity.city,
            state: entity.state,
            country: entity.country,
//            postcode: postcodeString,
            coordinates: CoordinatesDTO.convert(entity: entity.coordinates),
            timezone: TimezoneDTO.convert(entity: entity.timezone)
        )
    }
}

extension CoordinatesDTO: Mapper {
    typealias T = Self
    typealias U = Coordinates
    
    static func convert(entity: CoordinatesDTO) -> Coordinates {
        return Coordinates(
            latitude: Double(entity.latitude) ?? 0.0,
            longitude: Double(entity.longitude) ?? 0.0
        )
    }
}

extension StreetDTO: Mapper {
    typealias T = Self
    typealias U = Street
    
    static func convert(entity: StreetDTO) -> Street {
        return Street(
            number: entity.number,
            name: entity.name
        )
    }
}

extension TimezoneDTO: Mapper {
    typealias T = Self
    typealias U = Timezone
    
    static func convert(entity: TimezoneDTO) -> Timezone {
        return Timezone(
            offset: entity.offset,
            description: entity.description
        )
    }
}

extension LoginDTO: Mapper {
    typealias T = Self
    typealias U = Login
    
    static func convert(entity: LoginDTO) -> Login {
        return Login(
            uuid: entity.uuid,
            username: entity.username,
            password: entity.password,
            salt: entity.salt,
            md5: entity.md5,
            sha1: entity.sha1,
            sha256: entity.sha256
        )
    }
}

extension NameDTO: Mapper {
    typealias T = Self
    typealias U = Name
    
    static func convert(entity: NameDTO) -> Name {
        return Name(
            title: entity.title  ?? "",
            first: entity.first  ?? "",
            last: entity.last ?? ""
        )
    }
}

extension PictureDTO: Mapper {
    typealias T = Self
    typealias U = Picture
    
    static func convert(entity: PictureDTO) -> Picture {
        return Picture(
            large: URL(string: entity.large) ?? URL(string: "https://placeholder.com")!,
            medium: URL(string: entity.medium) ?? URL(string: "https://placeholder.com")!,
            thumbnail: URL(string: entity.thumbnail) ?? URL(string: "https://placeholder.com")!
        )
    }
}
