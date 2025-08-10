//
//  NukeImageLoader.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import SwiftUI
import NukeUI

final class NukeImageLoader: ImageLoaderProtocol {
   
    func imageView(for url: URL?, size: CGSize? = nil) -> AnyView {
       
        AnyView(
            LazyImage(source: url) { state in
                if let uiImage = state.imageContainer?.image {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                } else if state.error != nil {
                    Image(systemName: "person.crop.circle.badge.exclamationmark")
                        .resizable()
                        .scaledToFit()
                } else {
                    ProgressView()
                }
            }
            .frame(width: size?.width ?? 56, height: size?.height ?? 56)
            .clipped()
        )
    }
}
