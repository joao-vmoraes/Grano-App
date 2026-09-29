//
//  HeadercoffeeInfo.swift
//  Grano
//
//  Created by Maria Clara Souza  on 22/09/26.
//

import SwiftUI

struct HeadercoffeeInfo: View {
    
    @Bindable var coffee: Coffee
    
    var body: some View {
        
        VStack(spacing: 10) {
            
            Group {
                if let data = coffee.photoData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                } else {
                    Image(coffee.photo ?? "coffeecup")
                        .resizable()
                        .scaledToFill()
                }
            }
            .frame(width: 150, height: 145)
//            .clipped()
//            .padding()
//            .background(.quinary)
            .cornerRadius(20)
            
            Text(coffee.name)
                .fontDesign(.serif)
                .font(.title)
                .fontWeight(.semibold)
            
            Rating(rating: 4)
        }
    }
}

#Preview {
    HeadercoffeeInfo(coffee: Coffee(
        name: "nome",
        info: "",
        photo: "packageExample",
        stars: 4.5,
        bean: Bean(
            name: "mel e baunilha",
            brand: "Versado",
            info: "O grão perfeito para apreciar",
            initialGram: 300,
            currentGram: 250,
            roast: "clara",
            grind: "grao",
            notes: ["frutadas"]
            ),
        brew: Brew(
                name: "",
                coffee: 02,
                water: 04,
                proportion: 5,
                steps: [Step(name: "", timer: 4, info: "")]
            
        )
    ))
}
