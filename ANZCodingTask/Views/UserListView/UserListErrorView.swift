//
//  UserListErrorView.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import SwiftUI

struct UserListErrorView: View {
    let message: String
    let retryAction: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Text("Error").font(.headline)
            Text(message).font(.subheadline).foregroundColor(.red)
            Button("Retry", action: retryAction)
        }
        .padding()
    }
}


struct UserListErrorView_Previews: PreviewProvider {
    static var previews: some View {
        UserListErrorView(message: "Error", retryAction: {
            
        })
    }
}
