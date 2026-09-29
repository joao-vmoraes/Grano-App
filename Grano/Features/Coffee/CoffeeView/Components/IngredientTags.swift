//
//  IngredientTags.swift
//  Grano
//
//  Created by Luísa Simões on 29/09/26.
//

import SwiftUI

struct IngredientTags: View {
    let ingredients: [String]

    var body: some View {
        HStack {
            ForEach (0..<ingredients.count){ ingredient in
                Text(ingredients[ingredient])
                    .font(.body)
                    .lineLimit(1)
                    .fixedSize(horizontal: true, vertical: false)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .overlay(
                        Capsule()
                            .stroke(Color("AccentColor"), lineWidth: 1)
                    )
                
            }
            
              
        }
    }
}
#Preview {
    IngredientTags(ingredients: ["Leite", "Gelo"])
}
