//
//  BrewSheet1.swift
//  Grano
//
//  Created by João vitor moraes de andrade on 22/09/26.
//

import SwiftData
import SwiftUI

struct CoffeeSheet2: View {
    @Query var beans: [Bean]
    @Binding var selectedBean: Bean?
    @Binding var otherIngredients: Bool
    @Binding var page: Int

    var body: some View {
        VStack {
            Image("packageDefault")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {
                    

                    BeansListComponent(
                        selectedBean: $selectedBean,
                        beans: beans
                    )

                } header: {
                    Text("Qual o Grão Utilizado")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }

                HStack {
                    Text("Outros Ingredientes")
                    Spacer()
                    Toggle("", isOn: $otherIngredients)
                        .toggleStyle(.switch)
                }
            }

            if beans.isEmpty {
                Text("Adicione um grão para continuar")
            }
            NextButton(isDisable: false, action: { page += 1 })
                .disabled(selectedBean == nil)

                .listRowBackground(Color.white)
        }

        .presentationDetents([.fraction(0.9)])
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }

}

#Preview {
    CoffeeSheet2(
        selectedBean: .constant(nil),
        otherIngredients: .constant(false),
        page: .constant(5)
    )
}
