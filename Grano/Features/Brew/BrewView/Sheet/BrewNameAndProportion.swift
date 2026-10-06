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
                        "Gramas",
                        value: $gram,
                        format: .number
                    )

                    TextField(
                        "Água",
                        value: $water,
                        format: .number
                    )
                } header: {
                    Text("Quais as Proporções do Preparo")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)
            }
            .presentationDetents([.fraction(0.9)])

            NextButton(
                isDisable: false,
                action: {
                    page += 1
                }
            )
            .disabled(
                name.isEmpty ||
                gram == nil ||
                water == nil ||
                gram! <= 0 ||
                water! <= 0
            )
        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
        )
    }
}

#Preview {
    BrewNameAndProportion(
        name: .constant(""),
        gram: .constant(nil),
        water: .constant(nil),
        page: .constant(1)
    )
}
