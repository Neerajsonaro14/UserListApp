//
//  UserListLoadingView.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import SwiftUI

struct UserListLoadingView: View {
   
    var body: some View {
        ProgressView("Loading users…")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct UserListLoadingView_Previews: PreviewProvider {
    static var previews: some View {
        UserListLoadingView()
    }
}
