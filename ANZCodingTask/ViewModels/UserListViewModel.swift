//
//  UserListViewModel.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation


@MainActor
protocol UserListViewModelProtocol: ObservableObject {
    var users: [UserModel] { get }
    var isLoading: Bool { get }
    var errorMessage: String? { get }
    func loadUsers() async
    func loadUsersIfNeeded() async
}

@MainActor
final class UserListViewModel: UserListViewModelProtocol {
   
    @Published private(set) var users: [UserModel] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let userService: UserServiceProtocol
    private var isLoaded = false
    
    init(userService: UserServiceProtocol = UserService()) {
        self.userService = userService
    }
    
    func loadUsersIfNeeded() async {
        guard !isLoaded else { return }
        await loadUsers()
        isLoaded = true
    }
    
    func loadUsers() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false } // ensures loading stops even if error occurs
        
        do {
            let list = try await userService.fetchUsers()
            users = list
        } catch {
            errorMessage = (error as? NetworkError)?.errorDescription ?? error.localizedDescription
            users = []
        }
    }
    
#if DEBUG
    func setUsersForTesting(_ users: [UserModel]) {
        self.users = users
    }
#endif
}

extension UserListViewModelProtocol {
    var state: UserListViewState {
        if isLoading {
            return .loading
        } else if let error = errorMessage {
            return .error(error)
        } else if users.isEmpty {
            return .empty
        } else {
            return .loaded(users)
        }
    }
}
