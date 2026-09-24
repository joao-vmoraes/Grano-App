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
                    Text("Etapas de preparo")
                        .foregroundStyle(.secondary)
                        .padding(.leading, 10)

                    StepsList(steps: brew.steps)
                }
            }
            .padding()
        }
    }
}

#Preview {
    BrewInfo(
        brew: Brew.V60Brew
    )
}
