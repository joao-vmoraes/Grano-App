//
//  FlavorIssueTags.swift
//  Grano
//
//  Created by Maria Clara Souza  on 22/09/26.
//

import SwiftUI

struct FlavorIssueTags: View {
    var body: some View {
        HStack {
            Text("Muito amargo")
                .lineLimit(3)
                .fixedSize(horizontal: true, vertical: false)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 24)
                    .overlay(
                        Capsule()
                            .stroke(Color("AccentColor"), lineWidth: 1)
                            .frame(width: 355)
                    )
            }
    }
}

#Preview {
    FlavorIssueTags()
}
