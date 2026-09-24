//
//  Tags_overview.swift
//  Grano
//
//  Created by Débora Lemos on 18/09/26.
//

import SwiftUI

struct Tags_overview: View {
    var bean: Bean

    var body: some View {
        HStack {
            Text(bean.roast)
                .font(.body)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
                .padding(.horizontal, 12)
                .padding(.vertical, 4)
                .overlay(
                    Capsule()
                        .stroke(Color("AccentColor"), lineWidth: 1)
                )

            Text(bean.grind)
                .font(.body)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
                .padding(.horizontal, 12)
                .padding(.vertical, 4)
                .overlay(
                    Capsule()
                        .stroke(Color("AccentColor"), lineWidth: 1)
                )

            Text(bean.notes[0])
                .font(.body)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
                .padding(.horizontal, 12)
                .padding(.vertical, 4)
                .overlay(
                    Capsule()
                        .stroke(Color("AccentColor"), lineWidth: 1)
                )
        }
    }
}

#Preview {
    Tags_overview(
        bean: Bean(
            name: "oi",
            brand: "oi",
            info: "oi",
            initialGram: 5,
            currentGram: 5,
            roast: "Torra média",
            grind: "Em grão",
            notes: ["Chocolate"]
        )
    )
}
