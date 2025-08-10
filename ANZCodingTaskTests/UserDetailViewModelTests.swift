//
//  UserDetailViewModelTests.swift
//  ANZCodingTaskTests
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import XCTest

@testable import ANZCodingTask

final class UserDetailViewModelTests: XCTestCase {

    func testUserPropertyIsSetCorrectly() {
       
        // Arrange
        let mockUser = UserModel(id: 1, name: "Neeraj Sonaro", company: "ANZ", username: "Neeraj", email: "neeraj@example.com", address: "123 Street", zip: "560085", state: "Bangalore", country: "India", phone: "1234567890", photo: "")
        
        // Act
        let viewModel = UserDetailViewModel(user: mockUser)
        
        // Assert
        XCTAssertEqual(viewModel.user, mockUser, "User property should be set with the provided User")
    }
}
