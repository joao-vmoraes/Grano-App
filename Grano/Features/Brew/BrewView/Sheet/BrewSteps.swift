//
//  BrewStep.swift
//  Grano
//
//  Created by Débora Lemos on 06/10/26.
//

import SwiftUI

struct BrewStep: View {
    @Binding var steps: [Step]
    @Environment(\.dismiss) private var dismiss

    @State private var name: String = ""
    @State private var timer: Int?
    @State private var info: String = ""

    var body: some View {
        VStack {
            Image("brewstep")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {
                    TextField(
                        "Nome da etapa",
                        text: $name
                    )

                    TextField(
                        "Tempo em segundos",
                        value: $timer,
                        format: .number
                    )

                    TextField(
                        "Informações",
                        text: $info,
                        axis: .vertical
                    )
                    .lineLimit(3...8)
                } header: {
                    Text("Adicione sua etapa")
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
                    adicionarEtapa()
                }
            )
            .disabled(
                name.isEmpty ||
                timer == nil ||
                timer! <= 0
            )
        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
        )
    }

    private func adicionarEtapa() {
        let newStep = Step(
            name: name,
            timer: timer ?? 0,
            info: info.isEmpty ? nil : info
        )

        steps.append(newStep)
        dismiss()
    }
}

#Preview {
    BrewStep(
        steps: .constant([])
    )
}
