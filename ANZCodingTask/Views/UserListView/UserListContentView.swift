//
//  UserListContentView.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import SwiftUI

struct UserListContentView: View {
    
    let users: [UserModel]
    let imageLoader: ImageLoaderProtocol
    let onTap: (UserModel) -> Void

    var body: some View {
        List(users, id: \.id) { user in
            Button(action: { onTap(user) }) {
                HStack(spacing: 12) {
                    imageLoader.imageView(for: user.photoURL, size: CGSize(width: 56, height: 56))
                        .clipShape(Circle())

                    VStack(alignment: .leading, spacing: 4) {
                        Text(user.name)
                            .font(.headline)
                            .foregroundColor(.primary)

                        Text(user.email)
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        if !user.company.isEmpty {
                            Text(user.company)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding(.vertical, 8)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .listStyle(PlainListStyle())
    }
}

struct UserListContentView_Previews: PreviewProvider {
    static var previews: some View {
        UserListContentView(users: [], imageLoader: NukeImageLoader(), onTap: {_ in
            
        })
    }
}
