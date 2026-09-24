//
//  BeanSheet1.swift
//  Grano
//
//  Created by Luísa Simões on 22/09/26.
//
import SwiftUI

struct BeanSheet1: View {
    @Binding var beanName: String
    @Binding var beanBrand: String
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
            }
            .presentationDetents([.fraction(0.9)])
            .presentationBackgroundInteraction(.automatic)
            NextButton(isDisable: false, action: { page += 1 })
                .disabled(beanName == "" || beanBrand == "")

        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}

#Preview {
    BeanSheet1(
        beanName: .constant("Bolo de Chocolate"),
        beanBrand: .constant("Versado"),
        page: .constant(1)
    )
}
