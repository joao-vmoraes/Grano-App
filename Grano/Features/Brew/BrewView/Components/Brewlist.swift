//
//  Brewlist.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct Brewlist: View {
    var brew: Brew

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 15) {
                Text(brew.name)
                    .font(.title2)
                    .fontWeight(.bold)
                    .fontDesign(.serif)
                    .lineLimit(1)
                    .fixedSize(horizontal: true, vertical: false)

                BrewTagsList(brew: brew)
            }
            .padding(30)

            Spacer()

            Image(systemName: "chevron.right")
                .padding(30)
        }
        .background(.quaternary)
        .cornerRadius(20)
    }
}

#Preview {
    VStack {
        Brewlist(brew: Brew.V60Brew[0])
        Brewlist(brew: Brew.ChemexBrew[0])
        Brewlist(brew: Brew.PrensaFrancesaBrew[0])
    }
    .padding()
}
