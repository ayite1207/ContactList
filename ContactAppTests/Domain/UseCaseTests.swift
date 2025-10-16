//
//  UseCaseTests.swift
//  ContactAppTests
//
//  Created by Ayité FOLLY on 02/08/2025.
//

import XCTest
@testable import ContactApp

class FetchContactsUseCaseImplTests: XCTestCase {
    
    var sut: FetchContactsUseCaseImpl!
    var mockRepository: MockRandomUserRepository!
    
    override func setUp() {
        super.setUp()
        mockRepository = MockRandomUserRepository()
        sut = FetchContactsUseCaseImpl(repository: mockRepository)
    }
    
    override func tearDown() {
        sut = nil
        mockRepository = nil
        super.tearDown()
    }
    
    func testInvokeSuccess() async throws {
        // Given
        let expectedContacts = createMockContacts()
        mockRepository.mockResult = .success(expectedContacts)
        
        // When
        let contacts = try await sut.invoke()
        
        // Then
        XCTAssertEqual(contacts.results.count, expectedContacts.results.count)
        XCTAssertTrue(mockRepository.fetchContactsCalled)
    }
    
    func testInvokeFailure() async {
        // Given
        mockRepository.mockResult = .failure(APIError.serverError(500))
        
        // When & Then
        do {
            _ = try await sut.invoke()
            XCTFail("Should throw error")
        } catch {
            XCTAssertEqual(error as? APIError, APIError.serverError(500))
            XCTAssertTrue(mockRepository.fetchContactsCalled)
        }
    }
}
