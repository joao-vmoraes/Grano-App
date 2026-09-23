//
//  CoffeeSheet3.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 22/09/26.
//

import SwiftUI

struct CoffeeSheet3: View {
    @Binding var selectedBrew: Brew?
    @Binding var page: Int
    
    var body: some View {
        VStack {
            Image("brewreciple")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {

                    BrewsListInCoffee(selectedBrew: $selectedBrew)

                } header: {
                    Text("Método de Preparo Utilizado")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)
            }
            .presentationDetents([.fraction(0.9)])
            
            NextButton(isDisable: false, action: { page += 1 } )

        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())

    }
}

#Preview {
    CoffeeSheet3(selectedBrew: .constant(nil), page: .constant(5))
}
