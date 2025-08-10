//
//  UserService.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation

final class UserService: UserServiceProtocol {
   
    private let apiClient: APIClientProtocol
    private let endpoint: String

    init(apiClient: APIClientProtocol = APIClient(), endpoint: String = APIEndpoints.usersURLString) {
        self.apiClient = apiClient
        self.endpoint = endpoint
    }

    func fetchUsers() async throws -> [UserModel] {
        try await apiClient.fetchUsers(endpoint)
    }
}
