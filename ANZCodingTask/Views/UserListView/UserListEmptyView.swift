//
//  UserListEmptyView.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import SwiftUI

struct UserListEmptyView: View {
    var body: some View {
        Text("No users")
            .foregroundColor(.secondary)
    }
}

struct UserListEmptyView_Previews: PreviewProvider {
    static var previews: some View {
        UserListEmptyView()
    }
}
