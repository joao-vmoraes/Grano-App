//
//  FlavorIssueTags.swift
//  Grano
//
//  Created by Maria Clara Souza  on 22/09/26.
//

import SwiftUI

struct FlavorIssueTags: View {
    
    
    var body: some View {
       
            Text("Muito amargo")
                .lineLimit(3)
                .fixedSize(horizontal: true, vertical: false)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 24)
                    .overlay(
                        Capsule()
                            .stroke(Color("AccentColor"), lineWidth: 1)
                            .frame(width: 353)
                    )
    }
}

#Preview {
    FlavorIssueTags()
}

// algo a melhorar é colocar essa capsula ou rounded rect para ocupar x% da tela, dessa forma ela seria adaptável.
