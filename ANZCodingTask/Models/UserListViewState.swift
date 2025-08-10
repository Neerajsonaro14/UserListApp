//
//  UserListViewState.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation

enum UserListViewState {
    case loading
    case loaded([UserModel])
    case error(String)
    case empty
}
