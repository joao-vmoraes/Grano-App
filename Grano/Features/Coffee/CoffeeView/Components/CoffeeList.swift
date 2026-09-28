//
//  CoffeeList.swift
//  Grano
//
//  Created by Débora Lemos on 17/09/26.
//

import SwiftUI

struct CoffeeList: View {
    var coffee : Coffee
    var body: some View {
//        Section {
        ZStack (alignment: .topLeading){
                VStack (alignment: .leading, spacing: 10) {
                    Label("\(coffee.name)", systemImage: "")
                        .font(.title2)
                        .fontWeight(.bold)
                        .fontDesign(.serif)
//                        .lineLimit(1)
//                        .fixedSize(horizontal: true, vertical: false)
                    Text (coffee.bean.name)
                        
//                        .lineLimit(1)
//                        .fixedSize(horizontal: true, vertical: false)
                    
//                    HStack {
                        Tags(bean: coffee.bean)
//                            .scaledToFit()
//                    }
                    
                    
                }
                
                HStack {
                    Spacer()
                    Rating(rating : coffee.stars)
                        
                }
                    
            }
//            .padding(.leading, 25)
//            .padding(.horizontal, 25)
//            .clipShape(RoundedRectangle(cornerRadius: 30))
//        }
        
        
    }
}

#Preview {
    CoffeeList(
        coffee : Coffee (
            name: "Espresso",
            info: "skbcdwjf",
            cup : 2,
            photo: "coffeeBean",
            stars: 2.5,
            bean: Bean(
                name: "Bolo de Chocolate",
                brand: "Versado",
                info: "coffeeBean",
                initialGram: 200,
                currentGram: 200,
                roast: "Média",
                grind: "Em Grão",
                notes: ["Achocolatado"])
        )
    )
}
