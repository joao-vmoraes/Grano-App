//
//  BeanSheet1.swift
//  Grano
//
//  Created by Luísa Simões on 22/09/26.
//

import SwiftUI

struct BeanName: View {
    @Binding var beanName: String
    @Binding var beanBrand: String
    @Binding var grams: Int
    @Binding var page: Int

    var body: some View {
        VStack {
            Image("BeanSheetIcon")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {
                    TextField("Nome do Grão", text: $beanName)
                    TextField("Origem", text: $beanBrand)
                } header: {
                    Text("Nome do Grão e sua Origem")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)

                Section {
                    Picker("Gramatura do Pacote", selection: $grams) {
                        Text("250 g").tag(250)
                        Text("500 g").tag(500)
                        Text("750 g").tag(750)
                        Text("1 kg").tag(1000)
                    }
                } header: {
                    Text("Quantidade do Pacote")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)
            }
            .presentationDetents([.fraction(0.9)])
            .presentationBackgroundInteraction(.automatic)

            NextButton(isDisable: false, action: { page += 1 })
                .disabled(
                    beanName.isEmpty ||
                    beanBrand.isEmpty
                )
        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}

#Preview {
    BeanName(
        beanName: .constant("Bolo de Chocolate"),
        beanBrand: .constant("Versado"),
        grams: .constant(500),
        page: .constant(1)
    )
}
