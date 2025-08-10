//
//  UserListViewModelTests.swift
//  ANZCodingTaskTests
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import XCTest

@testable import ANZCodingTask

@MainActor
final class UserListViewModelTests: XCTestCase {
    
    var mockUserService: MockUserService!
    var viewModel: UserListViewModel!
    
    override func setUpWithError() throws {
        
        mockUserService = MockUserService()
        viewModel = UserListViewModel(userService: mockUserService)
        
    }
    
    override func tearDownWithError() throws {
        viewModel = nil
        mockUserService = nil
        super.tearDown()
    }
    
    func test_loadUsers_successfullyLoadsUsers() async {
       
        // Arrange
        let expectedUsers = [
           
            UserModel(id: 1, name: "Neeraj Sonaro", company: "ANZ", username: "Neeraj", email: "neeraj@example.com", address: "123 Street", zip: "560085", state: "Bangalore", country: "India", phone: "1234567890", photo: "")
        ]
        mockUserService.usersToReturn = expectedUsers
        
        // Act
        await viewModel.loadUsers()
        
        // Assert
        XCTAssertFalse(viewModel.isLoading, "Loading should be false after fetch")
        XCTAssertNil(viewModel.errorMessage, "Error message should be nil on success")
        XCTAssertEqual(viewModel.users, expectedUsers, "Users should be equal to mocked data")
    }
    
    func test_loadUsers_withError_setsErrorMessage() async {
       
        // Arrange
        mockUserService.shouldReturnError = true
        
        // Act
        await viewModel.loadUsers()
        
        // Assert
        XCTAssertFalse(viewModel.isLoading, "Loading should be false after fetch")
        XCTAssertNotNil(viewModel.errorMessage, "Error message should be set on failure")
        XCTAssertTrue(viewModel.users.isEmpty, "Users list should be empty on failure")
    }
    
    func test_loadUsersIfNeeded_loadsOnlyOnce() async {
       
        // Arrange
        let expectedUsers = [
            UserModel(id: 1, name: "Neeraj Sonaro", company: "ANZ", username: "Neeraj", email: "neeraj@example.com", address: "123 Street", zip: "560085", state: "Bangalore", country: "India", phone: "1234567890", photo: "")
        ]
        mockUserService.usersToReturn = expectedUsers
        
        // Act
        await viewModel.loadUsersIfNeeded()
        await viewModel.loadUsersIfNeeded() //call second time
        
        // Assert
        XCTAssertEqual(viewModel.users.count, 1, "Users should be loaded only once")
        XCTAssertFalse(viewModel.isLoading, "Loading should be false after fetch")
        XCTAssertNil(viewModel.errorMessage, "Error message should be nil on success")
    }
    
    func testLoadUsers_catchesError_andSetsErrorMessage() async {
        
        // Arrange
        let mockService = MockUserService()
        mockService.shouldReturnError = true
        let viewModel = UserListViewModel(userService: mockService)

        // Act
        await viewModel.loadUsers()

        // Assert
        XCTAssertTrue(viewModel.users.isEmpty, "Users should be cleared when error occurs")
        XCTAssertEqual(viewModel.errorMessage, "Network request failed: The operation couldn’t be completed. ( error -1.)")

    }
    
    func testState_isLoaded_whenUsersArePresent() {
       
        // Arrange
        let mockUsers = [
            UserModel(id: 1, name: "Neeraj Sonaro", company: "ANZ", username: "Neeraj", email: "neeraj@example.com", address: "123 Street", zip: "560085", state: "Bangalore", country: "India", phone: "1234567890", photo: "")
        ]
        let viewModel = UserListViewModel(userService: MockUserService())
        
        
        viewModel.setUsersForTesting(mockUsers)
        viewModel.errorMessage = nil
        viewModel.isLoading = false
        
        // Act
        let state = viewModel.state
        
        // Assert
        switch state {
        case .loaded(let users):
            XCTAssertEqual(users, mockUsers, "State should be loaded with correct users")
        default:
            XCTFail("Expected loaded state but got \(state)")
        }
    }
    
    
    
    
}
