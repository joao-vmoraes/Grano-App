//
//  BeansListComponent.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 22/09/26.
//

import SwiftUI

struct BrewsListInCoffee: View {
    @Binding var selectedBrew: Brew?
    let defaultBrews = [Brew.V60Brew, Brew.ChemexBrew, Brew.PrensaFrancesaBrew]

    var body: some View {
        
        ForEach(defaultBrews, id: \.self) { brew in
            Button {
                selectedBrew = brew[0]
            } label: {
                HStack {
                    Text(brew[0].name)
                    Spacer()

                    if selectedBrew == brew[0] {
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
    BrewsListInCoffee(
        selectedBrew: .constant(nil),

    )
}
