//
//  BrewInfo.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

import SwiftUI

struct BrewInfo: View {
    let brew: Brew
    @Environment(\.dismiss) private var dismiss
    @State private var showTimer = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 40) {
                Text(brew.name)
                    .font(.system(size: 34, design: .serif))
                    .bold()
                    .frame(maxWidth: .infinity)
                    .multilineTextAlignment(.center)

                BrewTagsOverview(brew: brew)
                    .frame(maxWidth: .infinity)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Proporção recomendada")
                        .foregroundStyle(.secondary)
                        .padding(.leading, 10)

                    ProportionElements(brew: brew)
                }

                VStack(alignment: .leading, spacing: 10) {
                    Button {
                        showTimer = true
                    } label: {
                        HStack {
                            Image(systemName: "play.fill")
                            Text("Iniciar preparo")
                                .bold()
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                    }
                    .buttonStyle(.bordered)
                    Spacer()
                    Text("Etapas de preparo")
                        .foregroundStyle(.secondary)
                        .padding(.leading, 10)

//                    List {
                        StepsList(steps: brew.steps)
//                    }
                }
            }
            .padding()
        }
        .sheet(isPresented: $showTimer) {
            StepTimerView(steps: brew.steps)
                .presentationDetents([.fraction(0.9)])
                .presentationDragIndicator(.visible)
        }
    }
}

#Preview {
    BrewInfo(
        brew: Brew.V60Brew
    )
}
