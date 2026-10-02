//
//  BrewsList.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 22/09/26.
//

import SwiftUI

struct BrewsList: View {
    @Binding var selectedBrew: Brew?
    let defaultBrews = [
        Brew.V60Brew,
        Brew.ChemexBrew,
        Brew.PrensaFrancesaBrew,
        Brew.AeropressBrew,
        Brew.CleverDripperBrew,
        Brew.KalitaWaveBrew,
    ]

    var body: some View {

        ForEach(defaultBrews, id: \.self) { brew in
            Button {
                selectedBrew = brew
            } label: {
                HStack {
                    Text(brew.name)
                    Spacer()

                    if selectedBrew == brew {
                        Image(systemName: "checkmark")
                            .foregroundStyle(.blue)
                            .fontWeight(.bold)
                    }

                }
            }
        }
    }
}

#Preview {
    BrewsList(
        selectedBrew: .constant(nil),

    )
}
