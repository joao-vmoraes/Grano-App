//
//  BrewSteps.swift
//  Grano
//
//  Created by Débora Lemos on 06/10/26.
//

import SwiftUI

struct BrewSteps: View {
    @Binding var steps: [Step]
    @Binding var page: Int

    @State private var stepName: String = ""
    @State private var stepTimerText: String = ""
    @State private var stepInfo: String = ""

    private var stepTimer: Int? {
        Int(stepTimerText)
    }

    private var isStepValid: Bool {
        guard !stepName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              let stepTimer,
              stepTimer > 0 else {
            return false
        }

        return true
    }

    var body: some View {
        VStack {
            Image("brewsteps")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {
                    TextField(
                        "Nome da etapa",
                        text: $stepName
                    )

                    TextField(
                        "Tempo em segundos",
                        text: $stepTimerText
                    )
                    .keyboardType(.numberPad)

                    TextField(
                        "Informações",
                        text: $stepInfo,
                        axis: .vertical
                    )
                    .lineLimit(1...4)
                    
                    Button {
                        adicionarEtapa()
                    } label: {
                        Label(
                            "Adicionar etapa",
                            systemImage: "plus"
                        )
                    }
                    .disabled(!isStepValid)
                    
                } header: {
                    Text("Adicione uma etapa")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)

                Section {
                    if steps.isEmpty {
                        Text("Nenhuma etapa adicionada.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(steps) { step in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(step.name)
                                    .font(.body)

                                Text("\(step.timer) segundos")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)

                                if let info = step.info,
                                   !info.isEmpty,
                                   info != " " {
                                    Text(info)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }

                    

                } header: {
                    Text("Etapas adicionadas")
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
            .disabled(steps.isEmpty)
        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
        )
    }

    private func adicionarEtapa() {
        guard let timer = stepTimer else {
            return
        }

        let newStep = Step(
            name: stepName.trimmingCharacters(in: .whitespacesAndNewlines),
            timer: timer,
            info: stepInfo.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                ? " " // pois pra mostrar a info é melhor n seja nil, no nosso caso
                : stepInfo
        )

        steps.append(newStep)

        stepName = ""
        stepTimerText = ""
        stepInfo = ""
    }
}

#Preview {
    BrewSteps(
        steps: .constant([]),
        page: .constant(2)
    )
}
