//
//  InfoRow.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import SwiftUI

struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text("\(label):").bold()
            Text(value)
            Spacer()
        }
        .font(.subheadline)
    }
}

struct InfoRow_Previews: PreviewProvider {
    static var previews: some View {
        InfoRow(label: "", value: "")
    }
}
