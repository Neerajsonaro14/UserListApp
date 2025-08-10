//
//  UserDetailView.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import SwiftUI

struct UserDetailView: View {
  
    @ObservedObject var viewModel: UserDetailViewModel
    let imageLoader: ImageLoaderProtocol

    init(viewModel: UserDetailViewModel, imageLoader: ImageLoaderProtocol) {
       
        self.viewModel = viewModel
        self.imageLoader = imageLoader
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                UserProfileImage(photoURL: viewModel.user.photoURL, imageLoader: imageLoader)

                Text(viewModel.user.name)
                    .font(.title2)
                    .bold()
                    .multilineTextAlignment(.center)

                UserInfoSection(user: viewModel.user)
            }
            .padding()
        }
        .navigationTitle("Details")
    }
}

//struct UserDetailView_Previews: PreviewProvider {
//    static var previews: some View {
//        UserDetailView()
//    }
//}
