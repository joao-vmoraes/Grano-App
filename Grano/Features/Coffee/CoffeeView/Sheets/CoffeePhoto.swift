//
//  BrewSheet1.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 22/09/26.
//

import SwiftUI

struct CoffeeSheet5: View {
    @Binding var photo: String
    @Binding var page: Int

    var onSave: () -> Void

    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack {
            Image("coffeephoto")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            HStack {
                Text("Registre o Seu Café!")
                    .frame(alignment: .leading)
                    .font(.title)
                    .fontDesign(.serif)
                    .fontWeight(.regular)
                    .foregroundStyle(.black)
                    .padding(.bottom, 20)
            }

            Button("Tirar Foto") {
                // Button Action
            }
            .frame(maxWidth: 340)
            .buttonStyle(.glassProminent)
            .controlSize(.extraLarge)
            .buttonBorderShape(.automatic)
            .tint(.blue)
            .buttonSizing(.flexible)

            .presentationDetents([.fraction(0.9)])

            Spacer()

            Button("Seguir Sem Foto") {
                // Button Action
            }
            .frame(maxWidth: 340)
            .buttonStyle(.glassProminent)
            .controlSize(.extraLarge)
            .buttonBorderShape(.automatic)
            .tint(Color.init(white: 0.4))
            .buttonSizing(.flexible)

            NextButton(
                isDisable: false,
                action: {
                    onSave()
                    dismiss()
                    page = 1
                }
            )

        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())

    }

}

#Preview {
    CoffeeSheet5(photo: .constant(""), page: .constant(5), onSave: {})
}
