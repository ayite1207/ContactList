//
//  TestHelpers.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 02/08/2025.
//

import Foundation
@testable import ContactApp

// MARK: - Test Data Creators
func createMockContactDTO() -> ContactDTO {
    return ContactDTO(
        gender: .male,
        name: NameDTO(title: "Mr", first: "John", last: "Doe"),
        location: LocationDTO(
            street: StreetDTO(number: 123, name: "Main St"),
            city: "Paris",
            state: "IDF",
            country: "France",
            coordinates: CoordinatesDTO(latitude: "48.8566", longitude: "2.3522"),
            timezone: TimezoneDTO(offset: "+1:00", description: "CET")
        ),
        email: "john.doe@example.com",
        login: LoginDTO(
            uuid: "123", username: "johndoe", password: "pass",
            salt: "salt", md5: "md5", sha1: "sha1", sha256: "sha256"
        ),
        dob: DobDTO(date: "1990-01-01T00:00:00.000Z", age: 33),
        registered: DobDTO(date: "2020-01-01T00:00:00.000Z", age: 3),
        phone: "01-23-45-67-89",
        cell: "06-12-34-56-78",
        id: IDDTO(name: "INSEE", value: "123456789"),
        picture: PictureDTO(
            large: "https://example.com/large.jpg",
            medium: "https://example.com/medium.jpg",
            thumbnail: "https://example.com/thumb.jpg"
        ),
        nat: "FR"
    )
}

func createMockContacts() -> Contacts {
    let dto = createMockContactDTO()
    return ContactsDTO.convert(entity: ContactsDTO(
        results: [dto],
        info: InfoDTO(seed: "test", results: 1, page: 1, version: "1.0")
    ))
}

// MARK: - Mock Endpoints
enum MockEndpoint: Endpoint {
    case test
    case invalidURL
    
    var baseURL: URL { URL(string: "https://test.com")! }
    var path: String { "/api" }
    var method: HTTPMethod { .get }
    var headers: [String: String]? { nil }
    var parameters: [String: String]? { nil }
    
    var url: URL? {
        switch self {
        case .test:
            return URL(string: "https://test.com/api")
        case .invalidURL:
            return nil
        }
    }
}
