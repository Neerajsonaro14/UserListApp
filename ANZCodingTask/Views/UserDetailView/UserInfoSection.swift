//
//  UserInfoSection.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import SwiftUI

struct UserInfoSection: View {
    let user: UserModel

    var body: some View {
        
        VStack(alignment: .leading, spacing: 8) {
            InfoRow(label: "Email", value: user.email)
            if let phone = user.phone { InfoRow(label: "Phone", value: phone) }
            if let addr = user.address { InfoRow(label: "Address", value: addr) }
            if let state = user.state, let country = user.country {
                InfoRow(label: "Location", value: "\(state), \(country)")
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color(UIColor.secondarySystemBackground))
        )
    }
}

