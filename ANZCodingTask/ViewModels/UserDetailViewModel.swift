//
//  UserDetailViewModel.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation

final class UserDetailViewModel: ObservableObject {
   
    let user: UserModel

    init(user: UserModel) {
        self.user = user
    }
}
