//
//  UserProfileImage.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import SwiftUI

struct UserProfileImage: View {
    let photoURL: URL?
    let imageLoader: ImageLoaderProtocol

    var body: some View {
        imageLoader.imageView(for: photoURL, size: CGSize(width: 140, height: 140))
            .clipShape(Circle())
    }
}

struct UserProfileImage_Previews: PreviewProvider {
    static var previews: some View {
        UserProfileImage(photoURL: URL(string: ""), imageLoader: NukeImageLoader())
    }
}
