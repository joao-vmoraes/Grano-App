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
    @State private var stepMinutes: Int = 0
    @State private var stepSeconds: Int = 0
    @State private var stepInfo: String = ""

    private var stepTimer: Int {
        (stepMinutes * 60) + stepSeconds
    }

    private var isStepValid: Bool {
        !stepName
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .isEmpty &&
        stepTimer > 0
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
                        "Descrição da etapa",
                        text: $stepInfo,
                        axis: .vertical
                    )
                    .lineLimit(1...4)

                    HStack {
                        Text("Tempo")

                        Spacer()

                        Picker("Minutos", selection: $stepMinutes) {
                            ForEach(0..<60, id: \.self) { minute in
                                Text("\(minute) min")
                                    .tag(minute)
                            }
                        }
                        .pickerStyle(.wheel)
                        .frame(width: 100)

                        Text(":")
                            .font(.title3)
                            .fontWeight(.medium)

                        Picker("Segundos", selection: $stepSeconds) {
                            ForEach(0..<60, id: \.self) { second in
                                Text("\(second) seg")
                                    .tag(second)
                            }
                        }
                        .pickerStyle(.wheel)
                        .frame(width: 100)
                    }
                    .frame(height: 80)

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

                                Text(formatTime(step.timer))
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
        let newStep = Step(
            name: stepName
                .trimmingCharacters(in: .whitespacesAndNewlines),
            timer: stepTimer,
            info: stepInfo
                .trimmingCharacters(in: .whitespacesAndNewlines)
                .isEmpty
                ? " "
                : stepInfo
        )

        steps.append(newStep)

        stepName = ""
        stepMinutes = 0
        stepSeconds = 0
        stepInfo = ""
    }

    private func formatTime(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let remainingSeconds = seconds % 60

        return String(
            format: "%02d:%02d",
            minutes,
            remainingSeconds
        )
    }
}

#Preview {
    BrewSteps(
        steps: .constant([]),
        page: .constant(2)
    )
}
