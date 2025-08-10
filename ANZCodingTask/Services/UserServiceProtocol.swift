//
//  UserServiceProtocol.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation

protocol UserServiceProtocol {
    
    func fetchUsers() async throws -> [UserModel]
}
