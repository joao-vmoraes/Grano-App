//
//  Tags.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct Tags: View {
    var bean: Bean

    var body: some View {
        HStack {
            Text(bean.roast)
                .font(.caption)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
                .padding(.horizontal, 9)
                .padding(.vertical, 4)
                .overlay(
                    Capsule()
                        .stroke(Color("AccentColor"), lineWidth: 1)
                )

            Text(bean.grind)
                .font(.caption)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
                .padding(.horizontal, 9)
                .padding(.vertical, 4)
                .overlay(
                    Capsule()
                        .stroke(Color("AccentColor"), lineWidth: 1)
                )

            Text(bean.notes[0])
                .font(.caption)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
                .padding(.horizontal, 9)
                .padding(.vertical, 4)
                .overlay(
                    Capsule()
                        .stroke(Color("AccentColor"), lineWidth: 1)
                )
        }
    }
}

#Preview {
    Tags(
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
