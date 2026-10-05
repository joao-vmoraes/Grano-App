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
    @Binding var selectedGram: Int
    @Binding var selectedWater: Int
    @Binding var brewName: String?

    var body: some View {
        VStack {
            Image("brewreciple")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)
            //campo de metodo de preparo
            Form {
                Section {

                    BrewsList(selectedBrew: $selectedBrew)
                        .onChange(of: selectedBrew) { _, brew in
                            selectedGram = brew!.coffee
                            selectedWater = brew!.water
                        }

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

                    //campo de cafe
                    HStack {
                        Text("Gramas de Café")

                        TextField(
                            "Gramas de café",
                            value: $selectedGram,
                            format: .number
                        )
                        .keyboardType(.numberPad)
                        .multilineTextAlignment(.trailing)
                    }

                    //campo de agua
                    HStack {
                        Text("Ml de água")

                        TextField(
                            "Ml de água",
                            value: $selectedWater,
                            format: .number
                        )
                        .keyboardType(.numberPad)
                        .multilineTextAlignment(.trailing)
                    }
                }
                .listRowBackground(Color.white)
            }

            Spacer()

                .presentationDetents([.fraction(0.9)])

            NextButton(isDisable: false, action: { page += 1 })
                .disabled(
                    selectedGram <= 0 || selectedWater <= 0
                        || selectedWater >= 2000
                )

        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())

    }
}

#Preview {
    CoffeeBrew(
        selectedBrew: .constant(nil),
        page: .constant(5),
        selectedGram: .constant(15),
        selectedWater: .constant(200),
        brewName: .constant("")
    )
}
