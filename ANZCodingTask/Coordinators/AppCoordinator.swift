//
//  AppCoordinator.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation
import SwiftUI

final class AppCoordinator: ObservableObject {
   
    @Published var path = NavigationPath()
    
    // To Push user detail onto the stack
    func showUserDetail(_ user: UserModel) {
        path.append(user)
    }
    
    // To clear the stack
    func popToRoot() {
        path.removeLast(path.count)
    }
}
