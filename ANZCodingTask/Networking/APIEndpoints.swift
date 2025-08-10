//
//  APIEndpoints.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation

enum APIEndpoints {
    
    static let baseURL = "https://fake-json-api.mock.beeceptor.com"
    static let users = "/users"
    static var usersURLString: String { baseURL + users }
}
