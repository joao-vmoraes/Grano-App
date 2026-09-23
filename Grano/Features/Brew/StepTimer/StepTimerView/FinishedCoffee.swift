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
            
            Text("Seu café está pronto para servir.")
                .font(.title3)
                .foregroundStyle(.primary)
                .multilineTextAlignment(.center)
            
            NavigationLink(destination:
                            BrewOverview()) { Text("Voltar para tela de preparo")
            }
                            .frame(maxWidth: 340)
                            .buttonStyle(.glassProminent)
                            .controlSize(.extraLarge)
                            .tint(.accent)
                            .padding(.bottom)
            
        }
    }
}



#Preview {
    FinishedCoffee()
}
