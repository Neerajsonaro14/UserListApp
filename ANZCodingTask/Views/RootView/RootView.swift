//
//  RootView.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation
import SwiftUI

struct RootView: View {
   
    @EnvironmentObject var coordinator: AppCoordinator

    private let userService = UserService()
    private let imageLoader = NukeImageLoader()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
           
            let listVM = UserListViewModel(userService: userService)

            UserListView(
                viewModel: listVM,
                imageLoader: imageLoader
            ) { user in
                coordinator.showUserDetail(user)
            }
            .navigationDestination(for: UserModel.self) { user in
                let detailVM = UserDetailViewModel(user: user)
                UserDetailView(viewModel: detailVM, imageLoader: imageLoader)
            }
        }
    }
}
