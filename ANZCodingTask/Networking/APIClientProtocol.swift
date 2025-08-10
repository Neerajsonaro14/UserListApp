//
//  APIClientProtocol.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation


protocol APIClientProtocol {
    func fetchUsers<T: Decodable>(_ urlString: String) async throws -> T
}
