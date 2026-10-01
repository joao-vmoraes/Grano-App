//
//  BrewMethodDetails.swift
//  Grano
//
//  Created by Débora Lemos on 30/09/26.
//

import SwiftUI

struct BrewMethodDetails: View {
    let brew: Brew

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                Text(brew.name)
                    .font(
                        .system(
                            size: 30,
                            weight: .bold,
                            design: .serif
                        )
                    )
                    .frame(maxWidth: .infinity)
                    .multilineTextAlignment(.center)
                    .padding(.top, 50)
                
                Text("Sobre o método")
                    .font(.headline)
                
                Text("")
                    .font(.body)
                    .foregroundStyle(.primary)
                
                Spacer()
            }
            .padding(24)
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
        .background(Color(.systemGray6))
        .ignoresSafeArea()
    }
}

#Preview {
    BrewMethodDetails(
        brew: Brew.V60Brew
    )
}
