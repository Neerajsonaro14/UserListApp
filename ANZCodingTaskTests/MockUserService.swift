//
//  MockUserService.swift
//  ANZCodingTaskTests
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation
@testable import ANZCodingTask

final class MockUserService: UserServiceProtocol {
   
    var usersToReturn: [UserModel] = []
    var shouldReturnError = false

    func fetchUsers() async throws -> [UserModel] {
        if shouldReturnError {
            throw NetworkError.requestFailed(NSError(domain: "", code: -1))
        }
        return usersToReturn
    }
}
