//
//  FinishedCoffee.swift
//  Grano
//
//  Created by Débora Lemos on 23/09/26.
//

import SwiftUI

struct FinishedCoffee: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "cup.and.heat.waves.fill")
                .font(.system(size: 52))
                .foregroundStyle(.accent)

            Text("Pronto!")
                .font(.largeTitle.bold())

            Text("Seu café está pronto para servir. \n Faça o registro dele na aba de Cafés!")
                .font(.title3)
                .foregroundStyle(.primary)
                .multilineTextAlignment(.center)
        }
        .padding(24)
    }
}

#Preview {
    FinishedCoffee()
}
