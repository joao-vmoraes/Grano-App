//
//  BrewSummary.swift
//  Grano
//
//  Created by Débora Lemos on 06/10/26.
//

import SwiftUI

struct BrewSummary: View {
    @Binding var name: String
    @Binding var gram: Int?
    @Binding var water: Int?
    @Binding var steps: [Step]

    @Environment(\.dismiss) private var dismiss

    var onSave: () -> Void

    var proportion: Double {
        guard let gram,
              gram > 0,
              let water,
              water > 0 else {
            return 0
        }

        return Double(water) / Double(gram)
    }

    var proportionText: String {
        guard proportion > 0 else {
            return "—"
        }

        return "1:\(Int(proportion.rounded()))"
    }

    var body: some View {
        VStack {
            Image("brewsummary")
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .padding(.bottom, 25)

            Form {
                Section {
                    LabeledContent(
                        "Nome",
                        value: name
                    )
                } header: {
                    Text("Método de Preparo")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)

                Section {
                    LabeledContent(
                        "Café",
                        value: "\(gram ?? 0) g"
                    )

                    LabeledContent(
                        "Água",
                        value: "\(water ?? 0) ml"
                    )

                    LabeledContent(
                        "Proporção",
                        value: proportionText
                    )
                } header: {
                    Text("Proporções")
                        .font(.title)
                        .fontDesign(.serif)
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                }
                .listRowBackground(Color.white)

                Section {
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
                } header: {
                    Text("Etapas")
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
                    onSave()
                    dismiss()
                }
            )
        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
        )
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
    BrewSummary(
        name: .constant("V60 da Débora"),
        gram: .constant(20),
        water: .constant(300),
        steps: .constant([
            Step(
                name: "Pré-infusão",
                timer: 30,
                info: "Adicione 50 ml de água."
            ),
            Step(
                name: "Primeira extração",
                timer: 60,
                info: "Adicione o restante da água."
            )
        ]),
        onSave: {}
    )
}
