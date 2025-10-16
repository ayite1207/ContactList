//
//  URLSessionAPIClientTests.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 02/08/2025.
//

import XCTest
@testable import ContactApp

class URLSessionAPIClientTests: XCTestCase {
    
    var sut: URLSessionAPIClient!
    var mockSession: MockURLSession!
    
    override func setUp() {
        super.setUp()
        mockSession = MockURLSession()
        sut = URLSessionAPIClient(session: mockSession)
    }
    
    override func tearDown() {
        sut = nil
        mockSession = nil
        super.tearDown()
    }
    
    func testRequestSuccess() async throws {
        // Given
        let expectedContacts = ContactsDTO(
            results: [createMockContactDTO()],
            info: InfoDTO(seed: "test", results: 1, page: 1, version: "1.0")
        )
        let data = try JSONEncoder().encode(expectedContacts)
        let response = HTTPURLResponse(url: URL(string: "https://test.com")!,
                                     statusCode: 200,
                                     httpVersion: nil,
                                     headerFields: nil)!
        
        mockSession.data = data
        mockSession.response = response
        
        // When
        let result: ContactsDTO = try await sut.request(MockEndpoint.test)
        
        // Then
        XCTAssertEqual(result.results.count, expectedContacts.results.count)
        XCTAssertEqual(result.info.seed, expectedContacts.info.seed)
    }
    
    func testRequestInvalidURL() async {
        // Given
        let invalidEndpoint = MockEndpoint.invalidURL
        
        // When & Then
        do {
            let _: ContactsDTO = try await sut.request(invalidEndpoint)
            XCTFail("Should throw invalidURL error")
        } catch {
            XCTAssertEqual(error as? APIError, APIError.invalidURL)
        }
    }
    
    func testRequestDecodingError() async {
        // Given
        let invalidData = "invalid json".data(using: .utf8)!
        let response = HTTPURLResponse(url: URL(string: "https://test.com")!,
                                     statusCode: 200,
                                     httpVersion: nil,
                                     headerFields: nil)!
        
        mockSession.data = invalidData
        mockSession.response = response
        
        // When & Then
        do {
            let _: ContactsDTO = try await sut.request(MockEndpoint.test)
            XCTFail("Should throw noData")
        } catch {
            XCTAssertEqual(error as? APIError, APIError.noData)
        }
    }
    
    func testRequestNetworkError() async {
        // Given
        mockSession.error = URLError(.notConnectedToInternet)
        
        // When & Then
        do {
            let _: ContactsDTO = try await sut.request(MockEndpoint.test)
            XCTFail("Should throw noData error")
        } catch {
            XCTAssertEqual(error as? APIError, APIError.noData)
        }
    }
}
