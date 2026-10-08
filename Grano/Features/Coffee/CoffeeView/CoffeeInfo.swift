//
//  CoffeeInfo.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

import SwiftUI



struct CoffeeInfo: View {

    @Bindable var coffee: Coffee

    var body: some View {
        

        ScrollView(showsIndicators: false) {
            VStack(alignment: .center, spacing: 38) {
                HeadercoffeeInfo(coffee: coffee)

                VStack(alignment: .leading, spacing: 15) {
                    Text("Grão utilizado")
                        .padding(.leading)
                        .foregroundStyle(.secondary)
                    VStack {
                        BeanUsed(bean: coffee.bean)

                        HStack {
                            TagsOverview(bean: coffee.bean)
                        }
                    }
                }

                
                if let brew = coffee.brew {
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Quantidade de café e água utilizados")
                            .padding(.leading)
                            .foregroundStyle(.secondary)
                        HStack {
                            GramsUsed(brew: brew)
                            WaterUsed(brew: brew)
                        }
                    }
                    if !coffee.ingredients.isEmpty {
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Ingredientes Extras")
                                .padding(.leading, 38)
                                .foregroundStyle(.secondary)
                            
                            IngredientTags(ingredients: coffee.ingredients)
                                .frame(maxWidth: .infinity)
                        }
                    }
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Método de Preparo Grano")
                            .padding(.leading)
                            .foregroundStyle(.secondary)
                        BrewMethod(brew: brew)
                    }
                }

                
                
                VStack(alignment: .leading) {
                    Text("Xícaras servidas")
                        .padding(.leading)
                        .foregroundStyle(.secondary)
                    HowManyCups(coffee: coffee)
                
                }

                VStack(alignment: .leading) {
                    Text("Minhas considerações")
                        .padding(.leading)
                        .foregroundStyle(.secondary)
                    UserComment(coffee: coffee)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    CoffeeInfo(
        coffee: Coffee(
            name: "nome",
            info: "",
            cup: 4,
            photo: "packageExample",
            ingredients: ["Leite", "Canela", "Mel"],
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
                    name: "Prensa Francesa",
                    coffee: 02,
                    water: 04,
                    proportion: 5,
                    steps: [Step(name: "", timer: 4, info: "")]
                
            )
        )
    )
}

