//
//  ImageLoaderProtocol.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation
import SwiftUI


protocol ImageLoaderProtocol {
    
    func imageView(for url: URL?, size: CGSize?) -> AnyView
}
