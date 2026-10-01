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
    @State private var showBrewDetails = false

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
                
                /// botao abaixo
                Button {
                    showBrewDetails = true
                } label: {
                    HStack(spacing: 8) {
                        Text("Conheça este método")
                            .fontWeight(.semibold)
                        Image(systemName: "arrow.up.right")
                            .font(.system(size: 11, weight: .semibold))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 5)
                    .foregroundStyle(.primary)
                }
                .buttonStyle(.bordered)
                
                /// botao acima
                VStack(alignment: .leading) {
                    Text("Proporção recomendada")
                        .foregroundStyle(.secondary)
                        .padding(.leading, 10)
                        .bold()
                    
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
                        .padding(.vertical, 12)
                        .foregroundStyle(.primary)
                    }
                    .buttonStyle(.bordered)
                    
                    Spacer()
                    
                    Text("Etapas de preparo")
                        .foregroundStyle(.secondary)
                        .padding(.leading, 10)
                        .bold()
                    
                    StepsList(steps: brew.steps)
                }
            }
            .padding()
        }
        .sheet(isPresented: $showBrewDetails) {
            BrewMethodDetails(brew: brew)
                .presentationDetents([.fraction(0.7)])
                .presentationDragIndicator(.visible)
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
        brew: Brew.AeropressBrew
    )
}
