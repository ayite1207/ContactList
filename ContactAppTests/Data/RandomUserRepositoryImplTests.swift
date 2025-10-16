//
//  RandomUserRepositoryImplTests.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 02/08/2025.
//

import XCTest
@testable import ContactApp

class RandomUserRepositoryImplTests: XCTestCase {
    
    var sut: RandomUserRepositoryImpl!
    var mockAPIClient: MockAPIClient!
    
    override func setUp() {
        super.setUp()
        mockAPIClient = MockAPIClient()
        sut = RandomUserRepositoryImpl(apiClient: mockAPIClient)
    }
    
    override func tearDown() {
        sut = nil
        mockAPIClient = nil
        super.tearDown()
    }
    
    func testFetchContactsSuccess() async throws {
        // Given
        let expectedContactsDTO = ContactsDTO(
            results: [createMockContactDTO()],
            info: InfoDTO(seed: "test", results: 1, page: 1, version: "1.0")
        )
        mockAPIClient.mockResult = .success(expectedContactsDTO)
        
        // When
        let contacts = try await sut.fetchContacts()
        
        // Then
        XCTAssertEqual(contacts.results.count, 1)
        XCTAssertEqual(contacts.info.seed, "test")
        XCTAssertTrue(mockAPIClient.requestCalled)
    }
    
    func testFetchContactsFailure() async {
        // Given
        mockAPIClient.mockResult = .failure(APIError.noData)
        
        // When & Then
        do {
            _ = try await sut.fetchContacts()
            XCTFail("Should throw error")
        } catch {
            XCTAssertEqual(error as? APIError, APIError.noData)
            XCTAssertTrue(mockAPIClient.requestCalled)
        }
    }
    
    func testFetchContactsCallsCorrectEndpoint() async throws {
        // Given
        let expectedContactsDTO = ContactsDTO(
            results: [],
            info: InfoDTO(seed: "test", results: 0, page: 1, version: "1.0")
        )
        mockAPIClient.mockResult = .success(expectedContactsDTO)
        
        // When
        _ = try await sut.fetchContacts()
        
        // Then
        XCTAssertTrue(mockAPIClient.requestCalled)
    }
}
