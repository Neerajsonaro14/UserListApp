//
//  UserListView.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import SwiftUI

struct UserListView<ViewModel: UserListViewModelProtocol>: View {
   
    @StateObject private var viewModel: ViewModel
    let imageLoader: ImageLoaderProtocol
    let onTap: (UserModel) -> Void

    init(viewModel: ViewModel, imageLoader: ImageLoaderProtocol, onTap: @escaping (UserModel) -> Void) {
    
        _viewModel = StateObject(wrappedValue: viewModel)
        self.imageLoader = imageLoader
        self.onTap = onTap
    }

    var body: some View {
      
        Group {
            switch viewModel.state {
            case .loading:
                UserListLoadingView()

            case .error(let message):
                UserListErrorView(message: message) {
                    Task { await viewModel.loadUsers() }
                }

            case .empty:
                UserListEmptyView()

            case .loaded(let users):
                UserListContentView(users: users, imageLoader: imageLoader, onTap: onTap)
            }
        }
        .navigationTitle("Users")
        .task {
            await viewModel.loadUsersIfNeeded()
        }
    }
}

//struct UserListView_Previews: PreviewProvider {
//    static var previews: some View {
//        UserListView(viewModel: <#UserListViewModel#>, imageLoader: <#ImageLoaderProtocol#>, onTap: <#(UserModel) -> Void#>)
//    }
//}
