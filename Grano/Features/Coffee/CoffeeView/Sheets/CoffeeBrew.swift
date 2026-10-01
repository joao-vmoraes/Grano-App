//
//  CoffeeSheet3.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 22/09/26.
//

import SwiftUI

struct CoffeeBrew: View {
    @Binding var selectedBrew: Brew?
    @Binding var page: Int
    @State var teste: String

    var body: some View {
        VStack {
            Image("brewreciple")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {

                    BrewsList(selectedBrew: $selectedBrew)

                } header: {
                    Text("Método de Preparo Utilizado")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)
                
                
                Section("Quantidades utilizadas") {
                
                    HStack {
                        Text("Gramas de Café")

                        TextField("sdaSDdas".lowercased(), text: $teste)
                            .multilineTextAlignment(.trailing)
                    }
                }
            }
            
            
            Spacer()

            
            .presentationDetents([.fraction(0.9)])

            NextButton(isDisable: false, action: { page += 1 })

        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())

    }
}

#Preview {
    CoffeeBrew(selectedBrew: .constant(nil), page: .constant(5), teste: "")
}
