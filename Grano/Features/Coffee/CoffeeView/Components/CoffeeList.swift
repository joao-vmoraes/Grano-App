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
        List {
            Section {
                HStack {
                    VStack (alignment : .leading){
                        Label("\(coffee.name)", systemImage: "")
                            .font(.system(size: 30, design: .serif))
                            .bold()
                        Text (coffee.bean.name)
                        HStack {
                            Tags(bean: coffee.bean)
                                .scaledToFit()
                            Tags(bean: coffee.bean)
                                .scaledToFit()
                        }
                        
                        
                    }
                    Text(String(format: "%.2f", coffee.stars))
                        .padding(.leading, 120)
                }
            }
            
        }
        
    }
}

#Preview {
    CoffeeList(
        coffee : Coffee (
            name: "Espresso",
            info: "skbcdwjf",
            cup : 2,
            photo: "coffeeBean",
            stars: 2.0,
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
