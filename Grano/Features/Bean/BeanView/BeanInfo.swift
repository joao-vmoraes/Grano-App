//
//  BeanInfo.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

import SwiftUI

struct BeanInfo: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 40) {
                                
                VStack(alignment: .leading, spacing: 16) {
                    Text("Grão Atual")
                        .font(.title2)
                        .fontDesign(.serif)
                        .fontWeight(.semibold)
                    
                    MainBean(
                        bean: Bean(
                            name: "Bolo de Chocolate",
                            brand: "Versado",
                            info: "Muito top",
                            initialGram: 250,
                            currentGram: 120,
                            roast: "Média",
                            grind: "Moído",
                            notes: ["Chocolate"]
                        )
                    )
                }
                
                VStack(alignment: .leading, spacing: 16) {
                    Text("Grãos Futuros")
                        .font(.title2)
                        .fontDesign(.serif)
                        .fontWeight(.semibold)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            AllBeansCard()
                            AllBeansCard()
                        }
                    }
                }
                
                VStack(alignment: .leading, spacing: 16) {
                    Text("Grãos Passados")
                        .font(.title2)
                        .fontDesign(.serif)
                        .fontWeight(.semibold)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            AllBeansCard()
                            AllBeansCard()
                            AllBeansCard()
                        }
                    }
                }
            }
            .padding(.horizontal, 32)
            .padding(.top, 20)
        }
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    BeanInfo()
}
