//
//  BrewNameAndProportion.swift
//  Grano
//
//  Created by Débora Lemos on 06/10/26.
//

import SwiftUI

struct BrewNameAndProportion: View {
    @Binding var name: String
    @Binding var gram: Int?
    @Binding var water: Int?
    @Binding var page: Int

    @State private var gramText: String = ""
    @State private var waterText: String = ""

    private var coffeeAmount: Int? {
        Int(gramText)
    }

    private var waterAmount: Int? {
        Int(waterText)
    }

    private var proportion: Double {
        guard let coffeeAmount,
              coffeeAmount > 0,
              let waterAmount,
              waterAmount > 0 else {
            return 0
        }

        return Double(waterAmount) / Double(coffeeAmount)
    }

    private var proportionText: String {
        guard proportion > 0 else {
            return "—"
        }

        return "1:\(Int(proportion.rounded()))"
    }

    private var isValid: Bool {
        guard !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              let coffeeAmount,
              let waterAmount else {
            return false
        }

        return coffeeAmount > 0 && waterAmount > 0
    }

    var body: some View {
        VStack {
            Image("brewsheet1")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {
                    TextField(
                        "Nome do preparo",
                        text: $name
                    )
                } header: {
                    Text("Nome do Método de Preparo")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)

                Section {
                    TextField(
                        "Café",
                        text: $gramText
                    )
                    .keyboardType(.numberPad)
                    
                    TextField(
                        "Água",
                        text: $waterText
                    )
                    .keyboardType(.numberPad)

                    

                    LabeledContent(
                        "Proporção",
                        value: proportionText
                    )
                } header: {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Proporções do Preparo")
                            .font(.title)
                            .fontDesign(.serif)
                            .fontWeight(.regular)
                            .foregroundStyle(.black)

                        Text("Defina a quantidade de água e café utilizada neste preparo. A proporção será calculada automaticamente.")
                            .font(.subheadline)
                            .foregroundStyle(.primary)
                    }
                    .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)
            }

            NextButton(
                isDisable: false,
                action: {
                    salvarDados()
                }
            )
            .disabled(!isValid)
            
        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
        )
    }

    //MARK "Salvar dados" essa nomenclatura pode mudar.
    private func salvarDados() {
        guard let coffeeAmount,
              let waterAmount else {
            return
        }

        gram = coffeeAmount
        water = waterAmount
        page += 1
    }
}

#Preview {
    BrewNameAndProportion(
        name: .constant("V60"),
        gram: .constant(30),
        water: .constant(400),
        page: .constant(1)
    )
}
