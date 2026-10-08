//
//  BrewSheet1.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 22/09/26.
//

import SwiftUI

struct CoffeeName: View {
    @Binding var page: Int
    @Binding var name: String

    var body: some View {
        VStack {
            Image("coffeecup")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {
                    TextField("Nome Do Café Preparado", text: $name)
                } header: {
                    Text("Qual Café Preparou?")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)
            }
            .presentationDetents([.fraction(0.9)])

            NextButton(isDisable: false, action: { page += 1 })

        }
        
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())

    }

}

#Preview {
    CoffeeName(page: .constant(1), name: .constant(""))
}
