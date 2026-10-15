//
//  BeanSheet6.swift
//  Grano
//
//  Created by Débora Lemos on 23/09/26.
//

import SwiftUI

struct BeanDescription: View {
    @Binding var page: Int
    @Binding var info: String
    var onSave: () -> Void
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack {
            Image("beanConversation")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)
            
            Form {
                Section {
                    TextField(
                        "Escreva aqui",
                        text: $info,
                        axis: .vertical
                    )
                    .lineLimit(3...9)
                } header: {
                    Text("Escreva Uma Breve Descrição Do Grão!")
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
            
//            Button("Seguir Sem Descrição") {
//                info = ""
//                dismiss()
//                page = 1
//            }
//            .frame(maxWidth: 340)
//            .buttonStyle(.glassProminent)
//            .controlSize(.extraLarge)
//            .buttonBorderShape(.automatic)
//            .tint(Color.init(white: 0.4))
//            .buttonSizing(.flexible)
            
            NextButton(
                isDisable: false,
                action: {
                    onSave()
                    dismiss()
                    page += 1
                }
            )
        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}

#Preview {
    BeanDescription(
        page: .constant(6),
        info: .constant(""),
        onSave: {}
    )
}
