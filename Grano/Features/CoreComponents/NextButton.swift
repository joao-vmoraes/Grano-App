//
//  NextButton.swift
//  Grano
//
//  Created by João Vitor Moraes de Andrade on 16/09/26.
//

import SwiftUI

struct NextButton: View {
    @State var isDisable: Bool
    @State var action: () -> Void

    var body: some View {

        HStack {
            Button {
                action()
            } label: {
                Text("Seguinte")

            }
            .frame(maxWidth: 340)
            .buttonStyle(.glassProminent)
            .controlSize(.extraLarge)
            .buttonBorderShape(.automatic)
            .tint(.blue)
            .buttonSizing(.flexible)
            .shadow(color: .black.opacity(0.08), radius: 4, y: 2)
            .shadow(color: .black.opacity(0.06), radius: 12, y: 6)

        }
        .disabled(isDisable)
    }
}

#Preview {
    NextButton(isDisable: false, action: { print("Ola Mundo") })
//    NextButton(isDisable: true)
}
